#!/usr/bin/env python3
"""
A Python script that uses the Requests library to call a REST API
and demonstrates how to work with API responses.
"""

import requests
import json
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def fetch_api_data(url):
    """Fetch data from the provided API URL"""
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raises an HTTPError for bad responses
        return response.json()
    except requests.exceptions.RequestException as e:
        print(f"Error fetching data from API: {e}")
        return None

def save_script_to_random_file():
    """Save this script to a randomly named .py file"""
    # Create a simple script that calls a REST API
    api_script_content = '''#!/usr/bin/env python3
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
    
    print("\\nResponse saved to api_response.json")
    
except requests.exceptions.RequestException as e:
    print(f"Error: {e}")
'''
    
    random_filename = generate_random_filename()
    
    with open(random_filename, 'w') as f:
        f.write(api_script_content)
    
    print(f"Script saved to {random_filename}")
    return random_filename

if __name__ == "__main__":
    print("This script demonstrates how to call a REST API using Requests")
    
    # Example API call
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    data = fetch_api_data(api_url)
    
    if data:
        print("Successfully fetched data from API:")
        print(json.dumps(data, indent=2)[:200] + "..." if len(json.dumps(data, indent=2)) > 200 else json.dumps(data, indent=2))
    
    # Save the script to a random .py file
    random_file = save_script_to_random_file()
    print(f"Created new script file: {random_file}")