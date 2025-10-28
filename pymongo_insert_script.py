import pymongo
import random
import string
from datetime import datetime

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

def insert_document():
    """Connect to MongoDB and insert a sample document"""
    try:
        # For this example, we'll use a mock connection
        # In a real scenario, you would connect to an actual MongoDB instance
        # client = pymongo.MongoClient("mongodb://localhost:27017/")
        
        # For demonstration purposes without an actual MongoDB server
        # we'll just show the code that would be used
        
        # Create a sample document to insert
        sample_document = {
            "name": "John Doe",
            "email": "john.doe@example.com",
            "age": 30,
            "city": "New York",
            "timestamp": datetime.now(),
            "random_id": ''.join(random.choices(string.ascii_letters + string.digits, k=8))
        }
        
        print("Sample document to insert:")
        print(sample_document)
        
        # In a real scenario, you would do:
        # db = client["sample_database"]
        # collection = db["users"]
        # result = collection.insert_one(sample_document)
        # print(f"Document inserted with ID: {result.inserted_id}")
        
        # Generate a random filename
        random_filename = generate_random_filename()
        print(f"\nRandom filename generated: {random_filename}")
        
        # Write the PyMongo insert code to the randomly named file
        with open(random_filename, 'w') as f:
            f.write('''import pymongo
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
''')
        
        print(f"PyMongo script saved to {random_filename}")
        
    except Exception as e:
        print(f"An error occurred: {e}")

if __name__ == "__main__":
    insert_document()