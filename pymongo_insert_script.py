import pymongo
import random
import string
from pymongo import MongoClient
import sys

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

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
        sample_document = {
            "name": "John Doe",
            "age": 30,
            "email": "john.doe@example.com",
            "timestamp": str(__import__('datetime').datetime.now()),
            "random_id": ''.join(random.choices(string.ascii_letters + string.digits, k=8))
        }
        
        # Insert the document
        result = collection.insert_one(sample_document)
        
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Close the connection
        client.close()
        
        return sample_document
        
    except pymongo.errors.ConnectionFailure:
        print("Could not connect to MongoDB. Please make sure MongoDB is running.")
        print("Creating a mock document for demonstration purposes.")
        
        # Create a mock document since MongoDB is not available
        mock_document = {
            "name": "John Doe",
            "age": 30,
            "email": "john.doe@example.com",
            "timestamp": str(__import__('datetime').datetime.now()),
            "random_id": ''.join(random.choices(string.ascii_letters + string.digits, k=8)),
            "status": "mock_document"
        }
        
        return mock_document

def create_random_script_file(document_data):
    """Create a new Python script with random name containing PyMongo code"""
    random_filename = generate_random_filename()
    
    script_content = f'''import pymongo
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
        sample_document = {document_data}
        
        # Insert the document
        result = collection.insert_one(sample_document)
        
        print(f"Document inserted with ID: {{result.inserted_id}}")
        
        # Close the connection
        client.close()
        
        return sample_document
        
    except pymongo.errors.ConnectionFailure:
        print("Could not connect to MongoDB. Please make sure MongoDB is running.")
        return None

if __name__ == "__main__":
    result = insert_document()
    if result:
        print(f"Successfully processed document: {{result}}")
    else:
        print("Failed to process document")
'''
    
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"PyMongo script saved to randomly named file: {random_filename}")
    return random_filename

if __name__ == "__main__":
    # Insert document (or create mock if MongoDB unavailable)
    document = insert_document()
    
    if document:
        # Create a new script file with random name
        random_file = create_random_script_file(document)
        print(f"Created new PyMongo script file: {random_file}")
    else:
        print("Failed to create document")