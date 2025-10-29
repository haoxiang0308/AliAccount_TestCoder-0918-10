import pymongo
import random
import string

# Connect to MongoDB (assumes MongoDB is running locally on default port)
client = pymongo.MongoClient("mongodb://localhost:27017/")

# Create a database
db = client["sample_database"]

# Create a collection
collection = db["sample_collection"]

# Generate some sample data to insert
sample_data = {
    "name": "John Doe",
    "age": 30,
    "email": "john.doe@example.com",
    "city": "New York",
    "random_id": ''.join(random.choices(string.ascii_letters + string.digits, k=10))
}

# Insert the document
result = collection.insert_one(sample_data)

print(f"Document inserted with ID: {result.inserted_id}")

# Verify the insertion by finding the document
found_doc = collection.find_one({"_id": result.inserted_id})
print(f"Inserted document: {found_doc}")

# Close the connection
client.close()