from fastapi import FastAPI
import uuid
import os

app = FastAPI()

@app.post("/data")
async def create_item(data: dict):
    """
    Accepts a POST request with JSON data and returns a confirmation.
    """
    # Process the received data here
    item_id = str(uuid.uuid4())
    return {
        "id": item_id,
        "received_data": data,
        "message": "Data received successfully"
    }

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)