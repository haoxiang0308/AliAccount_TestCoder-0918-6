import pymongo
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def insert_document():
    """Connect to MongoDB and insert a sample document"""
    try:
        # Connect to MongoDB (assumes MongoDB is running locally)
        client = pymongo.MongoClient("mongodb://localhost:27017/")
        
        # Create or connect to a database
        db = client["sample_db"]
        
        # Create or connect to a collection
        collection = db["sample_collection"]
        
        # Create a sample document to insert
        sample_document = {
            "name": "John Doe",
            "email": "john.doe@example.com",
            "age": 30,
            "city": "New York",
            "timestamp": pymongo.MongoClient().server_info()['localTime'] if client else None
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

def save_to_random_file():
    """Save this script to a randomly named .py file"""
    import os
    
    # Get the current script content
    current_script = '''import pymongo
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = "".join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def insert_document():
    """Connect to MongoDB and insert a sample document"""
    try:
        # Connect to MongoDB (assumes MongoDB is running locally)
        client = pymongo.MongoClient("mongodb://localhost:27017/")
        
        # Create or connect to a database
        db = client["sample_db"]
        
        # Create or connect to a collection
        collection = db["sample_collection"]
        
        # Create a sample document to insert
        sample_document = {
            "name": "John Doe",
            "email": "john.doe@example.com",
            "age": 30,
            "city": "New York",
            "timestamp": pymongo.MongoClient().server_info()["localTime"] if client else None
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

def save_to_random_file():
    """Save this script to a randomly named .py file"""
    import os
    
    # This function will be defined after the actual content is set
    
if __name__ == "__main__":
    inserted_id = insert_document()
    if inserted_id:
        print("Document insertion successful!")
        # Save this script to a random .py filename
        random_filename = generate_random_filename()
        with open(random_filename, "w") as f:
            f.write(current_script)
        print(f"Script saved to {random_filename}")
    else:
        print("Document insertion failed!")
'''

    # Insert the document first
    inserted_id = insert_document()
    if inserted_id:
        print("Document insertion successful!")
        # Save this script to a random .py filename
        random_filename = generate_random_filename()
        with open(random_filename, "w") as f:
            f.write(current_script)
        print(f"Script saved to {random_filename}")
    else:
        print("Document insertion failed!")

if __name__ == "__main__":
    save_to_random_file()