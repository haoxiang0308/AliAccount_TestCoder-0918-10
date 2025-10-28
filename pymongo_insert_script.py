import pymongo
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def insert_document():
    # Connect to MongoDB (assuming default localhost connection)
    try:
        client = pymongo.MongoClient("mongodb://localhost:27017/")
        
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
            "random_id": ''.join(random.choices(string.ascii_letters + string.digits, k=8))
        }
        
        # Insert the document
        result = collection.insert_one(sample_document)
        
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Verify the insertion by finding the document
        inserted_doc = collection.find_one({"_id": result.inserted_id})
        print(f"Inserted document: {inserted_doc}")
        
        # Create a random filename
        random_filename = generate_random_filename()
        
        # Write a simple script to the randomly named file
        with open(random_filename, 'w') as f:
            f.write('# This is a randomly generated Python script\n')
            f.write('import pymongo\n\n')
            f.write('def connect_to_mongo():\n')
            f.write('    client = pymongo.MongoClient("mongodb://localhost:27017/")\n')
            f.write('    return client["sample_db"]["sample_collection"]\n\n')
            f.write(f'# Sample document that was inserted:\n')
            f.write(f'# {sample_document}\n')
        
        print(f"Script saved to randomly named file: {random_filename}")
        
    except pymongo.errors.ConnectionFailure:
        print("Could not connect to MongoDB. Please make sure MongoDB is running.")
    except Exception as e:
        print(f"An error occurred: {e}")
    finally:
        if 'client' in locals():
            client.close()

def create_random_file_with_pymongo_code():
    """Create a randomly named Python file containing PyMongo code"""
    random_filename = generate_random_filename()
    
    # Write PyMongo code to the randomly named file
    with open(random_filename, 'w') as f:
        f.write('# This is a randomly generated Python script with PyMongo code\n')
        f.write('import pymongo\nimport random\nimport string\n\n')
        f.write('def connect_to_mongo():\n')
        f.write('    client = pymongo.MongoClient("mongodb://localhost:27017/")\n')
        f.write('    db = client["sample_db"]\n')
        f.write('    collection = db["sample_collection"]\n')
        f.write('    return collection\n\n')
        f.write('# Sample document structure\n')
        f.write('sample_document = {\n')
        f.write('    "name": "Sample User",\n')
        f.write('    "age": random.randint(18, 80),\n')
        f.write('    "email": f"sample{{random.randint(100, 999)}}@example.com",\n')
        f.write('    "city": "Sample City",\n')
        f.write('    "random_id": "".join(random.choices(string.ascii_letters + string.digits, k=8))\n')
        f.write('}\n\n')
        f.write('# Code to insert a document (would run if MongoDB was available)\n')
        f.write('# result = collection.insert_one(sample_document)\n')
        f.write('# print(f"Document inserted with ID: {result.inserted_id}")\n')
    
    print(f"PyMongo script saved to randomly named file: {random_filename}")
    return random_filename

if __name__ == "__main__":
    # Try to insert document if MongoDB is available
    try:
        insert_document()
    except Exception as e:
        print(f"Could not connect to MongoDB: {e}")
    
    # Create a random file with PyMongo code regardless of MongoDB connection
    print("Creating a random .py file with PyMongo code...")
    create_random_file_with_pymongo_code()