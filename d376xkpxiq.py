# This is a randomly generated Python script with PyMongo code
import pymongo
import random
import string

def connect_to_mongo():
    client = pymongo.MongoClient("mongodb://localhost:27017/")
    db = client["sample_db"]
    collection = db["sample_collection"]
    return collection

# Sample document structure
sample_document = {
    "name": "Sample User",
    "age": random.randint(18, 80),
    "email": f"sample{{random.randint(100, 999)}}@example.com",
    "city": "Sample City",
    "random_id": "".join(random.choices(string.ascii_letters + string.digits, k=8))
}

# Code to insert a document (would run if MongoDB was available)
# result = collection.insert_one(sample_document)
# print(f"Document inserted with ID: {result.inserted_id}")
