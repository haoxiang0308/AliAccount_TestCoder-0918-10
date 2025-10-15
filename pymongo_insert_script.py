import pymongo
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.py"

def insert_document():
    """Connect to MongoDB and insert a sample document"""
    try:
        # Connect to MongoDB (assuming local installation)
        client = pymongo.MongoClient("mongodb://localhost:27017/", serverSelectionTimeoutMS=2000)  # 2 second timeout
        
        # Test connection
        client.admin.command('ping')
        
        # Create/access database
        db = client["sample_db"]
        
        # Create/access collection
        collection = db["sample_collection"]
        
        # Document to insert
        sample_document = {
            "name": "John Doe",
            "age": 30,
            "email": "john.doe@example.com",
            "city": "New York",
            "timestamp": client.server_info()['localTime'] if client.admin.command('ping')['ok'] else None
        }
        
        # Insert the document
        result = collection.insert_one(sample_document)
        
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Verify the insertion by finding the document
        inserted_doc = collection.find_one({"_id": result.inserted_id})
        print(f"Inserted document: {inserted_doc}")
        
    except Exception as e:
        print(f"Could not connect to MongoDB or insert document: {e}")
        print("Creating a random Python file with PyMongo script anyway...")
        # Continue to create the random file even if MongoDB connection fails
        
    finally:
        # Create a Python file with random name containing this script
        random_filename = generate_random_filename()
        
        script_content = f'''# Auto-generated PyMongo script
import pymongo

def insert_sample_document():
    """Connect to MongoDB and insert a sample document"""
    try:
        # Connect to MongoDB
        client = pymongo.MongoClient("mongodb://localhost:27017/", serverSelectionTimeoutMS=2000)  # 2 second timeout
        
        # Test connection
        client.admin.command('ping')
        
        # Create/access database
        db = client["sample_db"]
        
        # Create/access collection
        collection = db["sample_collection"]
        
        # Document to insert
        sample_document = {{
            "name": "Jane Smith",
            "age": 25,
            "email": "jane.smith@example.com",
            "city": "San Francisco",
            "inserted_from": "{random_filename}"
        }}
        
        # Insert the document
        result = collection.insert_one(sample_document)
        
        print(f"Document inserted from {random_filename} with ID: {{result.inserted_id}}")
        
        # Close connection
        client.close()
        
    except Exception as e:
        print(f"An error occurred: {{e}}")

if __name__ == "__main__":
    insert_sample_document()
'''
        
        # Write the script to the randomly named file
        with open(random_filename, 'w') as file:
            file.write(script_content)
        
        print(f"Randomly named script saved as: {random_filename}")
        
        # Close connection if it was established
        try:
            client.close()
        except:
            pass

if __name__ == "__main__":
    insert_document()