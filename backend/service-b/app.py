from fastapi import FastAPI
import os

app = FastAPI()

@app.get("/ping")
def ping():
    return {"message": "pong from service B"}

@app.get("/data")
def data():
    return {"data": "Hello from service B"}
