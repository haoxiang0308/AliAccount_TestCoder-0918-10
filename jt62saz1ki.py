import pymongo

# Connect to MongoDB
client = pymongo.MongoClient("mongodb://localhost:27017/")

# Create/switch to a test database
db = client["test_database"]
collection = db["test_collection"]

# Sample document to insert
document_to_insert = {
    "name": "Jane Smith",
    "email": "jane.smith@example.com",
    "age": 25,
    "city": "San Francisco",
    "timestamp": "2023-01-01T00:00:00Z"
}

# Insert the document
result = collection.insert_one(document_to_insert)
print(f"Document inserted with ID: {result.inserted_id}")
