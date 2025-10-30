import random
import string
from pymongo import MongoClient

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
        # Connect to MongoDB (assuming local MongoDB instance)
        client = MongoClient('mongodb://localhost:27017/')
        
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
            "timestamp": "2023-10-30"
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
        print(f"An error occurred: {e}")

if __name__ == "__main__":
    insert_document()