import redis
import random
import string

# Connect to Redis (assuming default localhost:6379)
try:
    r = redis.Redis(host='localhost', port=6379, db=0, decode_responses=True)
    # Test connection
    r.ping()
    print("Connected to Redis successfully!")
except Exception as e:
    print(f"Could not connect to Redis: {e}")
    print("Make sure Redis server is running on localhost:6379")
    exit(1)

# Generate a random key and value for demonstration
random_key = 'key_' + ''.join(random.choices(string.ascii_letters + string.digits, k=8))
random_value = 'value_' + ''.join(random.choices(string.ascii_letters + string.digits, k=10))

# Set the key-value in Redis
r.set(random_key, random_value)
print(f"Set key '{random_key}' with value '{random_value}' in Redis")

# Verify the key was set by getting it back
retrieved_value = r.get(random_key)
print(f"Retrieved value for key '{random_key}': {retrieved_value}")