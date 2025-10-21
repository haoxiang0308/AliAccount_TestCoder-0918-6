import pymongo
import random
import string
from pymongo import MongoClient

def insert_document():
    """Connect to MongoDB and insert a sample document"""
    try:
        # Connect to MongoDB (assumes MongoDB is running locally)
        client = MongoClient("mongodb://localhost:27017/")
        
        # Test connection
        client.admin.command('ping')
        
        # Create or access database
        db = client["sample_db"]
        
        # Create or access collection
        collection = db["sample_collection"]
        
        # Create a sample document
        sample_document = {'name': 'John Doe', 'age': 30, 'email': 'john.doe@example.com', 'timestamp': '2025-10-21 16:48:28.376764', 'random_id': 'FRHnDXH4', 'status': 'mock_document'}
        
        # Insert the document
        result = collection.insert_one(sample_document)
        
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Close the connection
        client.close()
        
        return sample_document
        
    except pymongo.errors.ConnectionFailure:
        print("Could not connect to MongoDB. Please make sure MongoDB is running.")
        return None

if __name__ == "__main__":
    result = insert_document()
    if result:
        print(f"Successfully processed document: {result}")
    else:
        print("Failed to process document")
