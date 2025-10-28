import pymongo
import random
import string

def generate_random_filename():
    """Generate a random Python filename."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def insert_document():
    """Connect to MongoDB and insert a sample document."""
    try:
        # Create a MongoDB client (assuming MongoDB is running locally)
        # For a real application, you would use your actual connection string
        client = pymongo.MongoClient("mongodb://localhost:27017/")
        
        # Create or access a database
        db = client["sample_db"]
        
        # Create or access a collection
        collection = db["sample_collection"]
        
        # Create a sample document to insert
        sample_document = {
            "name": "John Doe",
            "email": "john.doe@example.com",
            "age": 30,
            "city": "New York",
            "timestamp": pymongo.MongoClient().server_info()['localTime'] if client.admin.command('ping')['ok'] else None
        }
        
        # Insert the document
        result = collection.insert_one(sample_document)
        
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Verify the insertion by finding the document
        inserted_doc = collection.find_one({"_id": result.inserted_id})
        print(f"Inserted document: {inserted_doc}")
        
        # Close the connection
        client.close()
        
        return result.inserted_id
        
    except Exception as e:
        print(f"An error occurred: {e}")
        return None

def create_random_file_with_content():
    """Create a randomly named Python file with PyMongo insert code."""
    random_filename = generate_random_filename()
    
    # Content for the randomly named file
    file_content = '''import pymongo

def insert_sample_document():
    """
    Connect to MongoDB and insert a sample document.
    NOTE: This example assumes MongoDB is running locally.
    For remote MongoDB instances, update the connection string accordingly.
    """
    try:
        # Connect to MongoDB (update connection string as needed)
        client = pymongo.MongoClient("mongodb://localhost:27017/")
        
        # Access database and collection
        db = client["test_database"]
        collection = db["users"]
        
        # Document to insert
        user_doc = {
            "first_name": "Jane",
            "last_name": "Smith",
            "email": "jane.smith@example.com",
            "age": 28,
            "registration_date": "2023-01-15"
        }
        
        # Insert the document
        result = collection.insert_one(user_doc)
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Close connection
        client.close()
        
        return result.inserted_id
        
    except Exception as e:
        print(f"Error: {e}")
        return None

# Execute the function
if __name__ == "__main__":
    inserted_id = insert_sample_document()
    if inserted_id:
        print(f"Successfully inserted document with ID: {inserted_id}")
    else:
        print("Failed to insert document")
'''

    # Write the content to the randomly named file
    with open(random_filename, 'w') as file:
        file.write(file_content)
    
    print(f"Created randomly named file: {random_filename}")
    return random_filename

if __name__ == "__main__":
    # Insert a document using the main function
    inserted_id = insert_document()
    
    # Create the randomly named file with PyMongo code
    random_file = create_random_file_with_content()
    
    print(f"Process completed. Document inserted with ID: {inserted_id}")
    print(f"Randomly named file created: {random_file}")