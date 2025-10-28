import pymongo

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
