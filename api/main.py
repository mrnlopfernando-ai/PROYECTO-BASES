
from typing import Any

import psycopg
from psycopg import sql
from fastapi import FastAPI, HTTPException, Request, Body, Query

from database import get_connection

app = FastAPI(
    title="U.S. Farmers Markets API",
    description="CRUD API for the normalized farmers markets database.",
    version="1.0.0",
)

# Only these tables and columns can be accessed by the API.
TABLES = {
    "market": {
        "pk": ["market_id"],
        "required": ["market_id", "product_info_available"],
        "columns": [
            "market_id", "market_name", "website", "facebook",
            "twitter", "youtube", "other_media", "address",
            "city", "city_entity", "county", "state", "zip",
            "coordinates", "location", "organic", "update_time",
            "product_info_available",
        ],
    },
    "product": {
        "pk": ["product_id"],
        "required": ["product_id", "product_name"],
        "columns": ["product_id", "product_name"],
    },
    "market_product": {
        "pk": ["market_id", "product_id"],
        "required": ["market_id", "product_id"],
        "columns": ["market_id", "product_id"],
    },
    "payment_method": {
        "pk": ["payment_id"],
        "required": ["payment_id", "payment_name"],
        "columns": ["payment_id", "payment_name"],
    },
    "market_payment": {
        "pk": ["market_id", "payment_id"],
        "required": ["market_id", "payment_id"],
        "columns": ["market_id", "payment_id"],
    },
    "market_season": {
        "pk": ["market_id", "season_number"],
        "required": ["market_id", "season_number"],
        "columns": ["market_id", "season_number", "date_expression"],
    },
    "market_season_schedule": {
        "pk": ["market_id", "season_number", "schedule_number"],
        "required": [
            "market_id", "season_number",
            "schedule_number", "schedule_text",
        ],
        "columns": [
            "market_id", "season_number",
            "schedule_number", "schedule_text",
        ],
    },
}


def get_table(table: str):
    if table not in TABLES:
        raise HTTPException(status_code=404, detail="Table not found")
    return TABLES[table]


def validate_payload(table: str, payload: dict[str, Any]):
    meta = get_table(table)
    unknown = set(payload) - set(meta["columns"])

    if unknown:
        raise HTTPException(
            status_code=400,
            detail=f"Unknown columns: {sorted(unknown)}",
        )

    missing = set(meta["required"]) - set(payload)

    if missing:
        raise HTTPException(
            status_code=400,
            detail=f"Missing required fields: {sorted(missing)}",
        )


def key_conditions(meta, request: Request):
    missing = [
        key for key in meta["pk"]
        if key not in request.query_params
    ]

    if missing:
        raise HTTPException(
            status_code=400,
            detail=f"Missing primary key parameters: {missing}",
        )

    conditions = sql.SQL(" AND ").join(
        sql.SQL("{}::text = %s").format(sql.Identifier(key))
        for key in meta["pk"]
    )

    values = [request.query_params[key] for key in meta["pk"]]
    return conditions, values


@app.get("/")
def home():
    return {"message": "U.S. Farmers Markets API is running"}


@app.get("/health/db")
def database_health():
    try:
        with get_connection() as connection:
            result = connection.execute(
                """
                SELECT
                    current_database() AS database,
                    current_user AS username,
                    COUNT(*) AS total_markets
                FROM public.market
                """
            ).fetchone()

        return {"status": "connected", **result}

    except (psycopg.Error, RuntimeError, ValueError) as exc:
        print(f"Database error: {exc!r}")
        raise HTTPException(
            status_code=503,
            detail="Database connection failed",
        ) from exc


# READ: list records
@app.get("/api/{table}")
def list_records(
    table: str,
    limit: int = Query(100, ge=1, le=500),
    offset: int = Query(0, ge=0),
):
    meta = get_table(table)

    statement = sql.SQL(
        "SELECT * FROM public.{} ORDER BY {} LIMIT %s OFFSET %s"
    ).format(
        sql.Identifier(table),
        sql.Identifier(meta["pk"][0]),
    )

    try:
        with get_connection() as connection:
            rows = connection.execute(
                statement, (limit, offset)
            ).fetchall()

        return {
            "table": table,
            "count": len(rows),
            "items": rows,
        }

    except psycopg.Error as exc:
        raise HTTPException(500, "Database query failed") from exc


# READ: get one record using its primary key
@app.get("/api/{table}/record")
def get_record(table: str, request: Request):
    meta = get_table(table)
    conditions, values = key_conditions(meta, request)

    statement = sql.SQL(
        "SELECT * FROM public.{} WHERE {}"
    ).format(sql.Identifier(table), conditions)

    try:
        with get_connection() as connection:
            row = connection.execute(statement, values).fetchone()

        if row is None:
            raise HTTPException(404, "Record not found")

        return row

    except psycopg.Error as exc:
        raise HTTPException(500, "Database query failed") from exc


# CREATE: insert a record
@app.post("/api/{table}", status_code=201)
def create_record(
    table: str,
    payload: dict[str, Any] = Body(...),
):
    meta = get_table(table)
    validate_payload(table, payload)

    columns = list(payload.keys())

    statement = sql.SQL(
        "INSERT INTO public.{} ({}) VALUES ({}) RETURNING *"
    ).format(
        sql.Identifier(table),
        sql.SQL(", ").join(map(sql.Identifier, columns)),
        sql.SQL(", ").join(sql.Placeholder() for _ in columns),
    )

    try:
        with get_connection() as connection:
            row = connection.execute(
                statement,
                [payload[column] for column in columns],
            ).fetchone()

        return row

    except psycopg.IntegrityError as exc:
        raise HTTPException(
            409, "Record conflicts with a key or database constraint"
        ) from exc
    except psycopg.Error as exc:
        raise HTTPException(400, "Could not insert record") from exc


# UPDATE: modify non-key fields
@app.put("/api/{table}/record")
def update_record(
    table: str,
    request: Request,
    payload: dict[str, Any] = Body(...),
):
    meta = get_table(table)
    conditions, key_values = key_conditions(meta, request)
    validate_payload(table, payload)

    updates = {
        key: value
        for key, value in payload.items()
        if key not in meta["pk"]
    }

    if not updates:
        raise HTTPException(
            405,
            "This table has no non-key fields to update. "
            "For relationship tables, delete and recreate the relation.",
        )

    set_clause = sql.SQL(", ").join(
        sql.SQL("{} = %s").format(sql.Identifier(column))
        for column in updates
    )

    statement = sql.SQL(
        "UPDATE public.{} SET {} WHERE {} RETURNING *"
    ).format(
        sql.Identifier(table),
        set_clause,
        conditions,
    )

    try:
        with get_connection() as connection:
            row = connection.execute(
                statement,
                list(updates.values()) + key_values,
            ).fetchone()

        if row is None:
            raise HTTPException(404, "Record not found")

        return row

    except psycopg.IntegrityError as exc:
        raise HTTPException(409, "Update violates a database constraint") from exc
    except psycopg.Error as exc:
        raise HTTPException(400, "Could not update record") from exc


# DELETE: delete one record
@app.delete("/api/{table}/record")
def delete_record(table: str, request: Request):
    meta = get_table(table)
    conditions, values = key_conditions(meta, request)

    statement = sql.SQL(
        "DELETE FROM public.{} WHERE {}"
    ).format(sql.Identifier(table), conditions)

    try:
        with get_connection() as connection:
            result = connection.execute(statement, values)

            if result.rowcount == 0:
                raise HTTPException(404, "Record not found")

        return {"message": "Record deleted successfully", "table": table}

    except psycopg.IntegrityError as exc:
        raise HTTPException(
            409, "Record cannot be deleted because it is referenced"
        ) from exc
    except psycopg.Error as exc:
        raise HTTPException(400, "Could not delete record") from exc
