from fastapi import FastAPI
import random
import string

app = FastAPI()

@app.post("/data")
async def create_item(data: dict):
    """
    A POST endpoint that accepts JSON data and returns a success message.
    """
    # Process the received data here
    # For demonstration purposes, we're just returning the received data
    return {
        "message": "Data received successfully",
        "received_data": data,
        "status": "success"
    }

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)