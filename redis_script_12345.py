import redis

# Connect to Redis server (default host is localhost, port 6379)
r = redis.Redis()

# Set a key-value pair in Redis
key = "my_key"
value = "my_value"
r.set(key, value)

print(f"Set {key} = {value} in Redis")