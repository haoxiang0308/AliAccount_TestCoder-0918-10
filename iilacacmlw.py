# Auto-generated PyMongo script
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
        sample_document = {
            "name": "Jane Smith",
            "age": 25,
            "email": "jane.smith@example.com",
            "city": "San Francisco",
            "inserted_from": "iilacacmlw.py"
        }
        
        # Insert the document
        result = collection.insert_one(sample_document)
        
        print(f"Document inserted from {random_filename} with ID: {result.inserted_id}")
        
        # Close connection
        client.close()
        
    except Exception as e:
        print(f"An error occurred: {e}")

if __name__ == "__main__":
    insert_sample_document()
