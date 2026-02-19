from fastapi import FastAPI
import os
import requests
import redis
import pymysql
from pymongo import MongoClient

app = FastAPI()

COMM_MODE = os.getenv("COMM_MODE", "rest")
DB_MODE = os.getenv("DB_MODE", "none")

SERVICE_B_URL = os.getenv("SERVICE_B_URL", "http://service-b:8000")

@app.get("/ping")
def ping():
    return {"message": "pong from service A"}

@app.get("/call-b")
def call_b():
    if COMM_MODE == "rest":
        response = requests.get(f"{SERVICE_B_URL}/data")
        return response.json()
    else:
        return {"message": f"Communication mode {COMM_MODE} not implemented yet"}

@app.get("/db-test")
def db_test():
    try:
        if DB_MODE == "mysql":
            connection = pymysql.connect(
                host="mysql",
                user="root",
                password="root"
            )
            return {"db": "Connected to MySQL"}

        elif DB_MODE == "mongo":
            client = MongoClient("mongodb://mongo:27017/")
            return {"db": "Connected to MongoDB"}

        elif DB_MODE == "redis":
            r = redis.Redis(host="redis", port=6379)
            r.set("test", "hello")
            return {"db": "Connected to Redis"}

        else:
            return {"db": "No database configured"}

    except Exception as e:
        return {"error": str(e)}

