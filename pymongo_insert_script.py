import pymongo
import random
import string
from datetime import datetime

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

def insert_document_example():
    """Example function to insert a document using PyMongo"""
    try:
        # Create a MongoDB client (connects to localhost:27017 by default)
        client = pymongo.MongoClient("mongodb://localhost:27017/")
        
        # Create or access a database
        db = client["sample_db"]
        
        # Create or access a collection
        collection = db["sample_collection"]
        
        # Create a document to insert
        document = {
            "name": "John Doe",
            "email": "john.doe@example.com",
            "age": 30,
            "registration_date": datetime.now(),
            "active": True
        }
        
        # Insert the document
        result = collection.insert_one(document)
        
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Close the connection
        client.close()
        
        return result.inserted_id
        
    except pymongo.errors.ConnectionFailure:
        print("Could not connect to MongoDB. Please make sure MongoDB is running.")
        return None
    except Exception as e:
        print(f"An error occurred: {e}")
        return None

def save_script_to_random_file():
    """Save this script to a randomly named .py file"""
    # Get the current script content
    script_content = '''import pymongo
import random
import string
from datetime import datetime

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

def insert_document_example():
    """Example function to insert a document using PyMongo"""
    try:
        # Create a MongoDB client (connects to localhost:27017 by default)
        client = pymongo.MongoClient("mongodb://localhost:27017/")
        
        # Create or access a database
        db = client["sample_db"]
        
        # Create or access a collection
        collection = db["sample_collection"]
        
        # Create a document to insert
        document = {
            "name": "John Doe",
            "email": "john.doe@example.com",
            "age": 30,
            "registration_date": datetime.now(),
            "active": True
        }
        
        # Insert the document
        result = collection.insert_one(document)
        
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Close the connection
        client.close()
        
        return result.inserted_id
        
    except pymongo.errors.ConnectionFailure:
        print("Could not connect to MongoDB. Please make sure MongoDB is running.")
        return None
    except Exception as e:
        print(f"An error occurred: {e}")
        return None

if __name__ == "__main__":
    insert_document_example()
'''
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Write the script content to the randomly named file
    with open(random_filename, 'w') as file:
        file.write(script_content)
    
    print(f"Script saved to: {random_filename}")
    return random_filename

if __name__ == "__main__":
    # Insert a document
    doc_id = insert_document_example()
    
    # Save this script to a randomly named file
    random_file = save_script_to_random_file()
    
    print(f"Document ID: {doc_id}")
    print(f"Script saved as: {random_file}")