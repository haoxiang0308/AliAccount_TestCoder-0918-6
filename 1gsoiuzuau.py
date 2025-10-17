#!/usr/bin/env python3
"""
PyMongo script to insert a document into a MongoDB collection.
This script connects to a MongoDB instance and inserts a sample document.
"""

from pymongo import MongoClient
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension."""
    random_name = \'\'\' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + \'\'\' 
    return f"{random_name}.py"

def insert_document():
    """
    Connect to MongoDB and insert a sample document.
    Note: This assumes MongoDB is running locally on default port 27017.
    """
    try:
        # Connect to MongoDB (assumes MongoDB is running locally)
        client = MongoClient('mongodb://localhost:27017/')
        
        # Create/access database
        db = client[\'sample_db\']
        
        # Create/access collection
        collection = db[\'sample_collection\']
        
        # Document to insert
        sample_document = {
            "name": "John Doe",
            "email": "john.doe@example.com",
            "age": 30,
            "city": "New York",
            "timestamp": "2023-10-17"
        }
        
        # Insert the document
        result = collection.insert_one(sample_document)
        
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Close the connection
        client.close()
        
        return result.inserted_id
        
    except Exception as e:
        print(f"An error occurred: {e}")
        return None

if __name__ == "__main__":
    print("Inserting document into MongoDB...")
    doc_id = insert_document()
    
    if doc_id:
        print("Document successfully inserted!")
    else:
        print("Failed to insert document.")
