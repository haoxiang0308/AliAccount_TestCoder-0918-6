from fastapi import FastAPI
from pydantic import BaseModel
from typing import Optional
import uuid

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
    item_id = str(uuid.uuid4())
    return {
        "id": item_id,
        "item": item,
        "message": "Item created successfully"
    }

# Additional sample POST endpoint
@app.post("/users/")
async def create_user(username: str, email: str):
    """
    A sample POST endpoint that creates a user
    """
    user_id = str(uuid.uuid4())
    return {
        "user_id": user_id,
        "username": username,
        "email": email,
        "status": "created"
    }

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)