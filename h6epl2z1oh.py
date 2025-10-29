from fastapi import FastAPI
from pydantic import BaseModel
from typing import Optional

app = FastAPI()

class Item(BaseModel):
    name: str
    description: Optional[str] = None
    price: float
    tax: Optional[float] = None

@app.post("/items/")
async def create_item(item: Item):
    """
    A sample POST endpoint that accepts an item and returns it with an ID
    """
    item_dict = item.dict()
    item_dict.update({"id": 123})
    return item_dict

# To run this: uvicorn h6epl2z1oh:app --reload