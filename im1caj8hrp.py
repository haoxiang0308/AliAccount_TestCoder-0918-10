# Auto-generated PyMongo script
import pymongo
import random
import string
from datetime import datetime

# Generate the same random filename for reference
random_filename = "im1caj8hrp.py"

def insert_sample_document():
    """Connect to MongoDB and insert a sample document"""
    try:
        # Connect to MongoDB
        client = pymongo.MongoClient("mongodb://localhost:27017/")
        
        # Access database and collection
        db = client["sample_db"]
        collection = db["sample_collection"]
        
        # Sample document to insert
        document = {
            "name": "Jane Smith",
            "email": "jane.smith@example.com",
            "age": 25,
            "created_at": datetime.now(),
            "random_id": ''.join(random.choices(string.ascii_letters + string.digits, k=8)),
            "source_file": "im1caj8hrp.py"
        }
        
        # Insert the document
        result = collection.insert_one(document)
        print(f"Document inserted in {random_filename} with ID: {result.inserted_id}")
        
        # Close connection
        client.close()
        return result.inserted_id
        
    except Exception as e:
        print(f"An error occurred in {random_filename}: {e}")
        return None

if __name__ == "__main__":
    inserted_id = insert_sample_document()
    if inserted_id:
        print(f"Successfully inserted document from {random_filename}")
    else:
        print(f"Failed to insert document from {random_filename}")
