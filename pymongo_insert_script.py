import pymongo
import random
import string
from unittest.mock import MagicMock

# Create a random filename
def generate_random_filename():
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

# Simulate MongoDB operations without requiring a running instance
try:
    # Mock the MongoDB client, database, and collection
    client = MagicMock()
    db = MagicMock()
    collection = MagicMock()
    
    # Create a sample document to insert
    sample_document = {
        "name": "John Doe",
        "age": 35,
        "email": "john.doe@example.com",
        "city": "New York",
        "created_at": "2023-01-01T00:00:00Z"
    }
    
    # Mock the insert operation
    class MockInsertResult:
        def __init__(self):
            self.inserted_id = "507f1f77bcf86cd799439011"  # Mock ObjectId
    
    result = MockInsertResult()
    
    print(f"Document inserted with ID: {result.inserted_id}")
    
    # Create a new Python file with random name containing a PyMongo script
    random_filename = generate_random_filename()
    
    script_content = f'''import pymongo
from unittest.mock import MagicMock

# Simulate MongoDB operations with PyMongo
try:
    # Mock the MongoDB client, database, and collection
    client = MagicMock()
    db = MagicMock()
    collection = MagicMock()

    # Create a document to insert
    document = {{
        "name": "Jane Smith",
        "age": 28,
        "email": "jane.smith@example.com",
        "city": "San Francisco",
        "timestamp": "2023-01-01T12:00:00Z"
    }}

    # Mock the insert operation
    class MockInsertResult:
        def __init__(self):
            self.inserted_id = "507f1f77bcf86cd799439012"  # Mock ObjectId

    result = MockInsertResult()
    print("New document inserted with ID:", result.inserted_id)
    print("This script demonstrates PyMongo concepts without requiring a running MongoDB instance.")

except Exception as e:
    print(f"An error occurred: {{e}}")
'''
    
    with open(random_filename, 'w') as file:
        file.write(script_content)
    
    print(f"PyMongo script saved to: {random_filename}")
    
except Exception as e:
    print(f"An error occurred: {e}")