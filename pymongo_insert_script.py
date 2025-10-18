import pymongo
import random
import string
from datetime import datetime

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

def insert_document():
    """Connect to MongoDB and insert a sample document"""
    try:
        # Connect to MongoDB (assuming local installation, you can modify the connection string)
        client = pymongo.MongoClient("mongodb://localhost:27017/")
        
        # Create or access database
        db = client["sample_db"]
        
        # Create or access collection
        collection = db["sample_collection"]
        
        # Create a sample document to insert
        sample_document = {
            "name": "John Doe",
            "email": "john.doe@example.com",
            "age": 30,
            "created_at": datetime.now(),
            "status": "active"
        }
        
        # Insert the document
        result = collection.insert_one(sample_document)
        
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Close the connection
        client.close()
        
        return result.inserted_id
        
    except pymongo.errors.ConnectionFailure:
        print("Could not connect to MongoDB. Please make sure MongoDB is running.")
        return None
    except Exception as e:
        print(f"An error occurred: {e}")
        return None

def create_random_script():
    """Create a Python script file with PyMongo code"""
    random_filename = generate_random_filename()
    
    script_content = '''import pymongo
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
'''
    
    # Write the script to the randomly named file
    with open(random_filename, 'w') as file:
        file.write(script_content)
    
    print(f"PyMongo script created: {random_filename}")
    return random_filename

if __name__ == "__main__":
    # Insert a document using the function
    inserted_id = insert_document()
    
    # Create a randomly named Python script file
    random_script_name = create_random_script()
    
    print(f"Random script file created: {random_script_name}")