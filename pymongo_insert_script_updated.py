import random
import string
from pymongo import MongoClient
import os

def generate_random_filename():
    """Generate a random filename with .py extension"""
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.py"

def insert_document():
    """
    Connect to MongoDB, insert a document, and save this script to a randomly named .py file
    """
    try:
        # Check if MONGO_URI environment variable exists, otherwise use localhost
        mongo_uri = os.getenv('MONGO_URI', 'mongodb://localhost:27017/')
        
        # Connect to MongoDB
        client = MongoClient(mongo_uri, serverSelectionTimeoutMS=5000)  # 5 second timeout
        
        # Test the connection
        client.server_info()  # Will throw an exception if connection fails
        
        # Create or connect to a database
        db = client['test_database']
        
        # Create or connect to a collection
        collection = db['test_collection']
        
        # Create a sample document to insert
        document = {
            "name": "John Doe",
            "email": "john.doe@example.com",
            "age": 30,
            "city": "New York",
            "timestamp": "2023-10-30",
            "random_id": random.randint(1000, 9999)
        }
        
        # Insert the document
        result = collection.insert_one(document)
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Generate a random filename
        random_filename = generate_random_filename()
        
        # Save this script to the randomly named file
        with open(__file__, 'r') as original_file:
            script_content = original_file.read()
        
        with open(random_filename, 'w') as new_file:
            new_file.write(script_content)
        
        print(f"Script saved to: {random_filename}")
        
        # Close the MongoDB connection
        client.close()
        
    except Exception as e:
        print(f"Connection error (this is expected if MongoDB is not running): {e}")
        
        # Generate a random filename
        random_filename = generate_random_filename()
        
        # Save this script to the randomly named file even if MongoDB connection fails
        with open(__file__, 'r') as original_file:
            script_content = original_file.read()
        
        with open(random_filename, 'w') as new_file:
            new_file.write(script_content)
        
        print(f"Script saved to: {random_filename}")
        print("Note: MongoDB connection failed, but the script was saved successfully.")

if __name__ == "__main__":
    insert_document()