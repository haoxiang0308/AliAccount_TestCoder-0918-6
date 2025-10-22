#!/usr/bin/env python3
"""
PyMongo script to insert a document into MongoDB
"""

from pymongo import MongoClient
import random
import string

def generate_random_document():
    """Generate a random document to insert"""
    return {
        "name": "Sample Document",
        "value": random.randint(1, 1000),
        "description": "This is a randomly generated document",
        "timestamp": "2023-01-01T00:00:00Z",
        "tags": ["sample", "test", "pymongo"]
    }

def main():
    # Connect to MongoDB (assumes MongoDB is running locally on default port 27017)
    try:
        client = MongoClient('mongodb://localhost:27017/')
        
        # Create/access database
        db = client['sample_database']
        
        # Create/access collection
        collection = db['sample_collection']
        
        # Generate and insert a random document
        document = generate_random_document()
        result = collection.insert_one(document)
        
        print(f"Document inserted with ID: {result.inserted_id}")
        print(f"Document: {document}")
        
        # Close the connection
        client.close()
        
    except Exception as e:
        print(f"An error occurred: {e}")

if __name__ == "__main__":
    main()