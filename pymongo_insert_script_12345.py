#!/usr/bin/env python3
"""
Python script using PyMongo to insert a document into MongoDB
"""

from pymongo import MongoClient
import random
import string

def generate_random_collection_name():
    """Generate a random collection name"""
    return 'collection_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))

def insert_document():
    """
    Connect to MongoDB and insert a sample document
    """
    try:
        # Create a MongoDB client (assumes MongoDB is running locally)
        client = MongoClient('mongodb://localhost:27017/')
        
        # Create/access a database
        db = client['sample_database']
        
        # Generate a random collection name
        collection_name = generate_random_collection_name()
        collection = db[collection_name]
        
        # Create a sample document to insert
        document = {
            'name': 'John Doe',
            'email': 'john.doe@example.com',
            'age': 30,
            'city': 'New York',
            'random_id': ''.join(random.choices(string.ascii_letters + string.digits, k=10)),
            'timestamp': '2023-01-01T00:00:00Z'
        }
        
        # Insert the document
        result = collection.insert_one(document)
        
        print(f"Document inserted successfully!")
        print(f"Document ID: {result.inserted_id}")
        print(f"Collection name: {collection_name}")
        print(f"Database name: sample_database")
        
        # Close the connection
        client.close()
        
        return result.inserted_id
        
    except Exception as e:
        print(f"An error occurred: {e}")
        return None

if __name__ == "__main__":
    print("Starting PyMongo insert operation...")
    inserted_id = insert_document()
    if inserted_id:
        print(f"Operation completed successfully. Inserted document ID: {inserted_id}")
    else:
        print("Operation failed.")