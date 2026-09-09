from fastapi import FastAPI

app = FastAPI()

@app.get("/")
def read_root():
    return {"messahe": "Hello world"}

@app.get("/id")
def im_asset():
    return {"asset_id": 11}