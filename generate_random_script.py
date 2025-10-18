import random
import string
import os

# PyMongo script content
pymongo_code = '''import pymongo
import random
import string

# Connect to MongoDB (assumes MongoDB is running locally on default port)
client = pymongo.MongoClient("mongodb://localhost:27017/")

# Create a random database name
db_name = "test_db_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
db = client[db_name]

# Create a random collection name
collection_name = "test_collection_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=6))
collection = db[collection_name]

# Create a document to insert with random data
document = {
    "name": "John Doe",
    "age": 30,
    "email": "john.doe@example.com",
    "random_id": ''.join(random.choices(string.ascii_letters + string.digits, k=10)),
    "timestamp": "2023-01-01T00:00:00Z"  # Using a placeholder since we can't connect during generation
}

# Insert the document
result = collection.insert_one(document)

print(f"Document inserted with ID: {result.inserted_id}")
print(f"Database: {db_name}")
print(f"Collection: {collection_name}")

# Close the connection
client.close()
'''

# Generate a random filename with .py extension
random_filename = "pymongo_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + ".py"

# Write the code to the randomly named file
with open(random_filename, 'w') as f:
    f.write(pymongo_code)

print(f"PyMongo script saved to: {random_filename}")