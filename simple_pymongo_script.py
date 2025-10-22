import pymongo
import random
import string
from datetime import datetime

def generate_random_filename():
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

# Connect to MongoDB (assuming local MongoDB instance)
try:
    client = pymongo.MongoClient("mongodb://localhost:27017/")
    # Create/Use a test database
    db = client["test_database"]
    collection = db["test_collection"]
    
    # Document to insert
    document = {
        "name": "John Doe",
        "age": 30,
        "email": "john.doe@example.com",
        "city": "New York",
        "timestamp": datetime.utcnow()
    }
    
    # Insert the document
    result = collection.insert_one(document)
    print(f"Document inserted with ID: {result.inserted_id}")
    
    client.close()
    print("MongoDB connection closed.")
    
except pymongo.errors.ConnectionFailure:
    print("Could not connect to MongoDB. Please ensure MongoDB is running.")
    # Even if MongoDB is not available, still create the random file
    
except Exception as e:
    print(f"An error occurred: {e}")
finally:
    # Create a new Python file with random name containing a PyMongo script
    random_filename = generate_random_filename()
    
    script_content = '''import pymongo
import random
import string
from datetime import datetime

# Connect to MongoDB
try:
    client = pymongo.MongoClient("mongodb://localhost:27017/")
    db = client["test_database"]
    collection = db["test_collection"]
    
    # Document to insert
    document = {
        "name": "Jane Smith",
        "age": 25,
        "email": "jane.smith@example.com",
        "city": "San Francisco",
        "timestamp": datetime.utcnow()
    }
    
    # Insert the document
    result = collection.insert_one(document)
    print(f"Document inserted with ID: {result.inserted_id}")
    
    client.close()
    print("MongoDB connection closed.")
    
except pymongo.errors.ConnectionFailure:
    print("Could not connect to MongoDB. Please ensure MongoDB is running.")
except Exception as e:
    print(f"An error occurred: {e}")
'''
    
    with open(random_filename, 'w') as file:
        file.write(script_content)
    
    print(f"New script saved as: {random_filename}")