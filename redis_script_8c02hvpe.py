import redis
import random
import string

def generate_random_key():
    """Generate a random key name"""
    return ''.join(random.choices(string.ascii_letters + string.digits, k=10))

def set_redis_key_value():
    """Connect to Redis and set a key-value pair"""
    try:
        # Connect to Redis (assuming default localhost:6379)
        r = redis.Redis(host='localhost', port=6379, db=0, decode_responses=True)
        
        # Generate a random key
        random_key = generate_random_key()
        value = "Hello, Redis!"
        
        # Set the key-value pair
        r.set(random_key, value)
        
        print(f"Successfully set key '{random_key}' with value '{value}'")
        
        # Verify the value was set
        retrieved_value = r.get(random_key)
        print(f"Retrieved value for key '{random_key}': {retrieved_value}")
        
    except redis.ConnectionError:
        print("Could not connect to Redis. Please make sure Redis server is running.")
    except Exception as e:
        print(f"An error occurred: {e}")

if __name__ == "__main__":
    set_redis_key_value()