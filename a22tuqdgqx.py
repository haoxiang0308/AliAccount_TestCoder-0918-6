import pymongo
from datetime import datetime

# Connect to MongoDB
client = pymongo.MongoClient("mongodb://localhost:27017/")

# Create or access database
db = client["sample_db"]

# Create or access collection
collection = db["sample_collection"]

# Create a sample document to insert
sample_document = {
    "name": "Jane Smith",
    "email": "jane.smith@example.com",
    "age": 28,
    "created_at": datetime.now(),
    "status": "active",
    "description": "This document was inserted using a randomly named Python script"
}

# Insert the document
result = collection.insert_one(sample_document)

print(f"Document successfully inserted with ID: {result.inserted_id}")

# Close the connection
client.close()
