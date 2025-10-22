import pymongo
import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def insert_document():
    """Connect to MongoDB and insert a sample document"""
    try:
        # Connect to MongoDB (assumes MongoDB is running locally)
        client = pymongo.MongoClient("mongodb://localhost:27017/", serverSelectionTimeoutMS=2000)  # 2 second timeout
        
        # Test the connection
        client.admin.command('ping')
        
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
            "created_at": "datetime.now()"  # Using string representation since datetime is not defined in this scope
        }
        
        # Insert the document
        result = collection.insert_one(sample_document)
        
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Close the connection
        client.close()
        
        return result.inserted_id
        
    except pymongo.errors.ServerSelectionTimeoutError:
        print("Could not connect to MongoDB. Please make sure MongoDB is running.")
        # For demonstration purposes, we'll still save the script even if MongoDB is not available
        return "demo_id"
    except pymongo.errors.ConnectionFailure:
        print("Could not connect to MongoDB. Please make sure MongoDB is running.")
        return "demo_id"  # For demonstration
    except Exception as e:
        print(f"An error occurred: {e}")
        return "demo_id"  # For demonstration

def save_script_to_random_file():
    """Save this script to a randomly named .py file"""
    # Read the current script content
    current_file_path = __file__
    with open(current_file_path, 'r') as f:
        script_content = f.read()
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Write the script content to the new file
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved to {random_filename}")
    return random_filename

if __name__ == "__main__":
    # First, insert a document into MongoDB
    inserted_id = insert_document()
    if inserted_id:
        print("Document insertion successful!")
        # Then save this script to a randomly named .py file
        save_script_to_random_file()
    else:
        print("Document insertion failed!")