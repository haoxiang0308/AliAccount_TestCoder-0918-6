import pymongo
import random
import string

def insert_document():
    """Connect to MongoDB and insert a sample document"""
    try:
        # Connect to MongoDB (assumes MongoDB is running locally)
        # If MongoDB is not available, this will demonstrate the code structure
        client = pymongo.MongoClient("mongodb://localhost:27017/", serverSelectionTimeoutMS=2000)  # 2 second timeout
        
        # Test connection
        client.admin.command('ping')
        
        # Create/access database
        db = client["sample_db"]
        
        # Create/access collection
        collection = db["sample_collection"]
        
        # Document to insert
        document = {{
            "name": "John Doe",
            "age": 30,
            "email": "john.doe@example.com",
            "random_id": ''.join(random.choices(string.ascii_letters + string.digits, k=8)),
            "source_file": "{random_filename}"
        }}
        
        # Insert the document
        result = collection.insert_one(document)
        
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Close the connection
        client.close()
        
        return document
        
    except Exception as e:
        print(f"An error occurred: {{e}}")
        print("Note: This is expected if MongoDB is not running.")
        # Create a document anyway to demonstrate the concept
        document = {{
            "name": "John Doe",
            "age": 30,
            "email": "john.doe@example.com",
            "random_id": ''.join(random.choices(string.ascii_letters + string.digits, k=8)),
            "source_file": "{random_filename}",
            "insert_status": "skipped_due_to_connection_error"
        }}
        return document

if __name__ == "__main__":
    inserted_doc = insert_document()
    print(f"Script executed from: {{__file__}}")
