#!/usr/bin/env python3
import requests
import json

# Example: Call a public REST API
url = "https://jsonplaceholder.typicode.com/posts/1"
try:
    response = requests.get(url)
    response.raise_for_status()
    
    data = response.json()
    print("API Response:")
    print(json.dumps(data, indent=2))
    
    # Save response to a file
    with open("api_response.json", "w") as f:
        json.dump(data, f, indent=2)
    
    print("\nResponse saved to api_response.json")
    
except requests.exceptions.RequestException as e:
    print(f"Error: {e}")
