import pymongo
from unittest.mock import MagicMock

# Simulate MongoDB operations with PyMongo
try:
    # Mock the MongoDB client, database, and collection
    client = MagicMock()
    db = MagicMock()
    collection = MagicMock()

    # Create a document to insert
    document = {
        "name": "Jane Smith",
        "age": 28,
        "email": "jane.smith@example.com",
        "city": "San Francisco",
        "timestamp": "2023-01-01T12:00:00Z"
    }

    # Mock the insert operation
    class MockInsertResult:
        def __init__(self):
            self.inserted_id = "507f1f77bcf86cd799439012"  # Mock ObjectId

    result = MockInsertResult()
    print("New document inserted with ID:", result.inserted_id)
    print("This script demonstrates PyMongo concepts without requiring a running MongoDB instance.")

except Exception as e:
    print(f"An error occurred: {e}")
