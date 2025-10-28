#!/usr/bin/env python3
"""
PyMongo script to insert a document into a MongoDB collection
"""

from pymongo import MongoClient
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.py"

def insert_document():
    """Connect to MongoDB and insert a sample document"""
    # Connect to MongoDB (assumes MongoDB is running locally on default port)
    client = MongoClient('mongodb://localhost:27017/')
    
    # Create/access database
    db = client['sample_db']
    
    # Create/access collection
    collection = db['sample_collection']
    
    # Create a sample document to insert
    document = {
        'name': 'John Doe',
        'email': 'john.doe@example.com',
        'age': 30,
        'city': 'New York',
        'timestamp': '2023-01-01T00:00:00Z'
    }
    
    # Insert the document
    result = collection.insert_one(document)
    
    print(f"Document inserted with ID: {result.inserted_id}")
    
    # Close the connection
    client.close()
    
    return result.inserted_id

if __name__ == "__main__":
    try:
        inserted_id = insert_document()
        print("Document inserted successfully!")
    except Exception as e:
        print(f"Could not insert document (likely MongoDB not running): {e}")
        print("Creating randomly named file anyway...")
    
    # Generate a random filename and save this script to that file
    random_filename = generate_random_filename()
    
    # Read the current script content
    with open(__file__, 'r') as original_file:
        script_content = original_file.read()
    
    # Write the script content to the randomly named file
    with open(random_filename, 'w') as new_file:
        new_file.write(script_content)
    
    print(f"Script saved to randomly named file: {random_filename}")