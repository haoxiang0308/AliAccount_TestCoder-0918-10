import pymongo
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
