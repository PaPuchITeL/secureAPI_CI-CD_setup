import os
import psycopg2
from fastapi import FastAPI
from psycopg2.extras import RealDictCursor
from dotenv import load_dotenv

load_dotenv()
app = FastAPI()


def get_db_connection():
    conn = psycopg2.connect(
        host=os.getenv("POSTGRES_HOST"),
        port=os.getenv("POSTGRES_PORT"),
        database=os.getenv("POSTGRES_DB"),
        user=os.getenv("POSTGRES_USER"),
        password=os.getenv("POSTGRES_PASSWORD"),
    )
    return conn


@app.get("/")
def read_root():
    return {"messahe": "Hello world"}


@app.get("/asset/{asset_id}")
def get_asset(asset_id: int):
    conn = get_db_connection()
    cursor = conn.cursor(cursor_factory=RealDictCursor)

    cursor.execute("SELECT * FROM assets WHERE id = %s", (asset_id,))
    asset = cursor.fetchone()

    cursor.close
    conn.close

    if asset:
        return {"asset": dict(asset)}
    else:
        return {"error": "Asset not found"}


@app.get("/assets")
def get_all_assets():
    conn = get_db_connection()
    cursor = conn.cursor(cursor_factory=RealDictCursor)

    cursor.execute("SELECT * FROM assets")
    assets = cursor.fetchall()

    cursor.close
    conn.close

    return {"assets": [dict(asset) for asset in assets]}


@app.get("/id")
def im_asset():
    return {"asset_id": 11}
