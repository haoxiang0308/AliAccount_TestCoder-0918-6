import pymongo
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    letters = string.ascii_lowercase
    random_string = ''.join(random.choice(letters) for i in range(10))
    return f"pymongo_document_{random_string}.py"

def insert_document():
    """
    Connect to MongoDB and insert a sample document
    Note: This example assumes MongoDB is running locally
    """
    try:
        # Connect to MongoDB (assumes MongoDB is running locally on default port 27017)
        client = pymongo.MongoClient("mongodb://localhost:27017/")
        
        # Create or access a database
        db = client["sample_database"]
        
        # Create or access a collection
        collection = db["sample_collection"]
        
        # Create a sample document to insert
        sample_document = {
            "name": "John Doe",
            "email": "john.doe@example.com",
            "age": 30,
            "city": "New York",
            "registration_date": "2023-01-15",
            "random_id": ''.join(random.choices(string.ascii_letters + string.digits, k=8))
        }
        
        # Insert the document
        result = collection.insert_one(sample_document)
        
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Close the connection
        client.close()
        
        return result.inserted_id
        
    except pymongo.errors.ConnectionFailure:
        print("Could not connect to MongoDB. Please ensure MongoDB is running.")
        return None
    except Exception as e:
        print(f"An error occurred: {e}")
        return None

if __name__ == "__main__":
    print("Inserting document into MongoDB...")
    inserted_id = insert_document()
    
    if inserted_id:
        print(f"Successfully inserted document with ID: {inserted_id}")
    else:
        print("Failed to insert document")
        
    # Generate and create a random .py file with some content
    random_filename = generate_random_filename()
    
    with open(random_filename, 'w') as f:
        f.write(f'''# This is a randomly generated Python file
# Generated on document insertion: {inserted_id if inserted_id else 'failed'}

document_id = "{inserted_id if inserted_id else 'None'}"
print(f"Document was inserted with ID: {{document_id}}")
''')
    
    print(f"Random Python file created: {random_filename}")