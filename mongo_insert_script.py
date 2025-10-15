import random
import string
from pymongo import MongoClient

# Connect to MongoDB (assumes a local instance or adjust connection string)
client = MongoClient('mongodb://localhost:27017/')

# Access a database (creates it if it doesn't exist)
db = client['my_test_database']

# Access a collection (creates it if it doesn't exist)
collection = db['test_collection']

# Generate a random string for the filename
random_filename = 'generated_script_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.py'

# Define the document to insert
document_to_insert = {
    "name": "Generated Document",
    "value": 42,
    "description": "This document was inserted by a dynamically named script.",
    "source_file": random_filename
}

# Insert the document into the collection
result = collection.insert_one(document_to_insert)

print(f"Document inserted with ID: {result.inserted_id} into collection: {collection.name}")
print(f"This script was conceptually saved as: {random_filename}")

# Close the connection
client.close()
