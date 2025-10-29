import pymongo
import random
import string
from datetime import datetime

def generate_random_filename():
    """Generate a random Python filename"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

def insert_document():
    """Connect to MongoDB and insert a sample document"""
    try:
        # For this example, we'll use a local MongoDB instance
        # In a real scenario, you would connect to your MongoDB server
        client = pymongo.MongoClient("mongodb://localhost:27017/")
        
        # Create a database and collection
        db = client["sample_db"]
        collection = db["sample_collection"]
        
        # Create a sample document to insert
        document = {
            "name": "John Doe",
            "email": "john.doe@example.com",
            "age": 30,
            "created_at": datetime.now(),
            "random_id": ''.join(random.choices(string.ascii_letters + string.digits, k=8))
        }
        
        # Insert the document
        result = collection.insert_one(document)
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Close the connection
        client.close()
        return result.inserted_id
        
    except Exception as e:
        print(f"An error occurred: {e}")
        return None

# Generate a random filename
random_filename = generate_random_filename()
print(f"Random filename generated: {random_filename}")

# Create the content for the randomly named Python file
script_content = f'''# Auto-generated PyMongo script
import pymongo
import random
import string
from datetime import datetime

# Generate the same random filename for reference
random_filename = "{random_filename}"

def insert_sample_document():
    """Connect to MongoDB and insert a sample document"""
    try:
        # Connect to MongoDB
        client = pymongo.MongoClient("mongodb://localhost:27017/")
        
        # Access database and collection
        db = client["sample_db"]
        collection = db["sample_collection"]
        
        # Sample document to insert
        document = {{
            "name": "Jane Smith",
            "email": "jane.smith@example.com",
            "age": 25,
            "created_at": datetime.now(),
            "random_id": ''.join(random.choices(string.ascii_letters + string.digits, k=8)),
            "source_file": "{random_filename}"
        }}
        
        # Insert the document
        result = collection.insert_one(document)
        print(f"Document inserted in {{random_filename}} with ID: {{result.inserted_id}}")
        
        # Close connection
        client.close()
        return result.inserted_id
        
    except Exception as e:
        print(f"An error occurred in {{random_filename}}: {{e}}")
        return None

if __name__ == "__main__":
    inserted_id = insert_sample_document()
    if inserted_id:
        print(f"Successfully inserted document from {{random_filename}}")
    else:
        print(f"Failed to insert document from {{random_filename}}")
'''

# Write the script content to the randomly named file
with open(random_filename, 'w') as f:
    f.write(script_content)

print(f"Script saved to {random_filename}")

# Also run the insertion from this main script
inserted_id = insert_document()
if inserted_id:
    print(f"Successfully inserted initial document with ID: {inserted_id}")
else:
    print("Failed to insert initial document")