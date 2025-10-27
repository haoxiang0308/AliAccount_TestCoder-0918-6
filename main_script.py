import pymongo
import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def create_pymongo_script():
    """Create a Python script using PyMongo to insert a document"""
    # Generate random filename
    random_filename = generate_random_filename()
    
    # Generate a random value to include in the document
    random_value = random.randint(1000, 9999)
    
    # PyMongo script content
    pymongo_script_content = f'''import pymongo

def insert_document():
    """Connect to MongoDB and insert a sample document"""
    try:
        # Connect to MongoDB (assuming default localhost connection)
        client = pymongo.MongoClient("mongodb://localhost:27017/")
        
        # Create or access database
        db = client["sample_db"]
        
        # Create or access collection
        collection = db["sample_collection"]
        
        # Sample document to insert
        sample_document = {{
            "name": "John Doe",
            "email": "john.doe@example.com",
            "age": 30,
            "city": "New York",
            "random_id": {random_value},
            "timestamp": pymongo.MongoClient().server_info()['localTime'] if client else None
        }}
        
        # Insert the document
        result = collection.insert_one(sample_document)
        print(f"Document inserted with ID: {{result.inserted_id}}")
        
        # Close the connection
        client.close()
        
        return result.inserted_id
    except Exception as e:
        print(f"Error inserting document: {{e}}")
        return None

if __name__ == "__main__":
    inserted_id = insert_document()
    if inserted_id:
        print(f"Successfully inserted document with ID: {{inserted_id}}")
    else:
        print("Failed to insert document")
'''
    
    # Write the script to the randomly named file
    with open(random_filename, 'w') as file:
        file.write(pymongo_script_content)
    
    print(f"Created PyMongo script in file: {random_filename}")
    return random_filename

if __name__ == "__main__":
    created_file = create_pymongo_script()
    print(f"PyMongo script saved to: {os.path.abspath(created_file)}")