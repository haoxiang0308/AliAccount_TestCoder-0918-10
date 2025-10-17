import pymongo
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def create_pymongo_script():
    """Create a PyMongo script that inserts a document"""
    script_content = '''import pymongo
from pymongo import MongoClient

# Connect to MongoDB (assumes MongoDB is running locally on default port 27017)
client = MongoClient('mongodb://localhost:27017/')

# Create or access a database
db = client['sample_database']

# Create or access a collection
collection = db['sample_collection']

# Create a document to insert
document = {
    "name": "John Doe",
    "email": "john.doe@example.com",
    "age": 30,
    "city": "New York",
    "created_at": "2023-01-01"
}

# Insert the document into the collection
result = collection.insert_one(document)

# Print the inserted document's ID
print(f"Document inserted with ID: {result.inserted_id}")

# Verify the insertion by finding the document
retrieved_document = collection.find_one({"_id": result.inserted_id})
print(f"Retrieved document: {retrieved_document}")

# Close the connection
client.close()
'''

    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Write the script to the randomly named file
    with open(random_filename, 'w') as file:
        file.write(script_content)
    
    print(f"PyMongo script created and saved as: {random_filename}")
    return random_filename

if __name__ == "__main__":
    created_file = create_pymongo_script()
    print(f"Successfully created {created_file} with PyMongo insert functionality.")