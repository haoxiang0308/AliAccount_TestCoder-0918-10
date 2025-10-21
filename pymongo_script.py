import pymongo
import random
import string

# Create a random filename
def generate_random_filename():
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

# Connect to MongoDB (assumes MongoDB is running locally)
try:
    client = pymongo.MongoClient("mongodb://localhost:27017/")
    
    # Create/switch to a test database
    db = client["test_database"]
    
    # Create/switch to a test collection
    collection = db["test_collection"]
    
    # Create a sample document to insert
    sample_document = {
        "name": "John Doe",
        "email": "john.doe@example.com",
        "age": 30,
        "city": "New York",
        "timestamp": "2023-01-01T00:00:00Z"
    }
    
    # Insert the document
    result = collection.insert_one(sample_document)
    
    print(f"Document inserted with ID: {result.inserted_id}")
    
    # Verify the document was inserted
    inserted_doc = collection.find_one({"_id": result.inserted_id})
    print(f"Inserted document: {inserted_doc}")
    
    # Create the script content that will insert a document
    script_content = '''import pymongo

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
'''
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Write the script to the randomly named file
    with open(random_filename, 'w') as file:
        file.write(script_content)
    
    print(f"Script saved to randomly named file: {random_filename}")
    
except pymongo.errors.ConnectionFailure:
    print("Could not connect to MongoDB. Please ensure MongoDB is running.")
    
    # Generate a random filename and create the script file anyway
    random_filename = generate_random_filename()
    
    # Create the script content that will insert a document
    script_content = '''import pymongo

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
'''

    # Write the script to the randomly named file
    with open(random_filename, 'w') as file:
        file.write(script_content)
    
    print(f"Script saved to randomly named file: {random_filename}")
except Exception as e:
    print(f"An error occurred: {e}")
    
    # Generate a random filename and create the script file anyway
    random_filename = generate_random_filename()
    
    # Create the script content that will insert a document
    script_content = '''import pymongo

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
'''

    # Write the script to the randomly named file
    with open(random_filename, 'w') as file:
        file.write(script_content)
    
    print(f"Script saved to randomly named file: {random_filename}")