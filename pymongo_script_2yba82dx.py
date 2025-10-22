#!/usr/bin/env python3
"""
PyMongo script to insert a document into MongoDB
This script was randomly generated
"""

from pymongo import MongoClient
import random
import string
from datetime import datetime

def generate_random_document():
    """Generate a random document to insert"""
    return {
        "name": f"Document_{random.randint(1000, 9999)}",
        "value": random.randint(1, 1000),
        "description": f"Random document created at {datetime.now().isoformat()}",
        "status": random.choice(["active", "inactive", "pending"]),
        "tags": random.sample(["python", "pymongo", "mongodb", "document", "insert", "test"], 3),
        "metadata": {
            "created_by": "pymongo_script",
            "random_id": ''.join(random.choices(string.ascii_letters + string.digits, k=10))
        }
    }

def main():
    # Connect to MongoDB (assumes MongoDB is running locally on default port 27017)
    try:
        client = MongoClient('mongodb://localhost:27017/', serverSelectionTimeoutMS=5000)
        
        # Test connection
        client.admin.command('ping')
        print("Connected to MongoDB successfully!")
        
        # Create/access database
        db = client['random_documents_db']
        
        # Create/access collection
        collection = db['documents']
        
        # Generate and insert a random document
        document = generate_random_document()
        result = collection.insert_one(document)
        
        print(f"Document inserted with ID: {result.inserted_id}")
        print(f"Inserted document: {document}")
        
        # Verify the document was inserted by finding it
        inserted_doc = collection.find_one({"_id": result.inserted_id})
        if inserted_doc:
            print(f"Verified document exists in collection: {bool(inserted_doc)}")
        
        # Close the connection
        client.close()
        print("Connection closed.")
        
    except Exception as e:
        print(f"An error occurred: {e}")

if __name__ == "__main__":
    main()