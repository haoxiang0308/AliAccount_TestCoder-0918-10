import pymongo
from datetime import datetime
import random
import string

# Connect to MongoDB (replace with your connection string)
# client = pymongo.MongoClient("mongodb://localhost:27017/")

# Create a sample document
document = {
    "name": "Jane Smith",
    "email": "jane.smith@example.com",
    "age": 28,
    "city": "San Francisco",
    "timestamp": datetime.now(),
    "random_id": ''.join(random.choices(string.ascii_letters + string.digits, k=8))
}

print("Document to insert:", document)

# In a real scenario, you would insert the document like this:
# db = client["sample_database"]
# collection = db["users"]
# result = collection.insert_one(document)
# print(f"Document inserted with ID: {result.inserted_id}")
