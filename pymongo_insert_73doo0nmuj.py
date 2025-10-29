import pymongo
import random
import string

try:
    # Connect to MongoDB (assuming local installation with default port)
    client = pymongo.MongoClient("mongodb://localhost:27017/", serverSelectionTimeoutMS=5000)
    
    # Test connection
    client.admin.command('ping')
    
    # Create a random database name
    db_name = "test_db_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    db = client[db_name]

    # Create a random collection name
    collection_name = "test_collection_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=6))
    collection = db[collection_name]

    # Create a document to insert with random elements
    document = {
        "name": "Test Document",
        "value": random.randint(1, 100),
        "description": "This is a randomly generated test document",
        "random_id": ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    }

    # Insert the document
    result = collection.insert_one(document)

    print(f"Document inserted with ID: {result.inserted_id}")
    print(f"Database name: {db_name}")
    print(f"Collection name: {collection_name}")
    print(f"Document: {document}")

except pymongo.errors.ServerSelectionTimeoutError:
    print("MongoDB server is not available. Here's what would have been inserted:")
    
    # Generate random values for display purposes
    db_name = "test_db_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    collection_name = "test_collection_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=6))
    document = {
        "name": "Test Document",
        "value": random.randint(1, 100),
        "description": "This is a randomly generated test document",
        "random_id": ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    }
    
    print(f"Database name: {db_name}")
    print(f"Collection name: {collection_name}")
    print(f"Document: {document}")
    print("Connection to MongoDB failed - server may not be running")

# Close the connection if client was created successfully
try:
    client.close()
except:
    pass
