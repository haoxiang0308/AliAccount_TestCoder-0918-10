#!/usr/bin/env python3
"""
A Python script that connects to Redis and sets a key-value pair.
"""

import redis
import sys

def set_redis_key_value():
    """
    Connects to Redis and sets a key-value pair.
    """
    try:
        # Connect to Redis server (assumes Redis is running on localhost:6379)
        r = redis.Redis(host='localhost', port=6379, db=0, decode_responses=True)
        
        # Set a key-value pair
        key = "example_key"
        value = "example_value"
        
        result = r.set(key, value)
        
        if result:
            print(f"Successfully set key '{key}' with value '{value}'")
        else:
            print(f"Failed to set key '{key}'")
            
        # Verify the value was set
        retrieved_value = r.get(key)
        print(f"Retrieved value for '{key}': {retrieved_value}")
        
        return True
        
    except redis.ConnectionError:
        print("Error: Could not connect to Redis server. Please ensure Redis is running.")
        return False
    except Exception as e:
        print(f"An error occurred: {e}")
        return False

if __name__ == "__main__":
    print("Connecting to Redis and setting a key-value pair...")
    success = set_redis_key_value()
    
    if success:
        print("Operation completed successfully!")
    else:
        print("Operation failed!")
        sys.exit(1)