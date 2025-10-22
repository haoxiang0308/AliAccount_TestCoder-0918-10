#!/usr/bin/env python3
"""
Python script to call a REST API using the Requests library.
This script makes a GET request to a sample API and saves the response to a file.
"""

import requests
import json
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def call_rest_api():
    """Call a REST API and return the response."""
    # Using JSONPlaceholder API as an example
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        response = requests.get(api_url)
        response.raise_for_status()  # Raises an HTTPError for bad responses
        return response.json()
    except requests.exceptions.RequestException as e:
        print(f"Error making API request: {e}")
        return None

def main():
    """Main function to call the API and save this script with a random name."""
    # Get the content of this script
    with open(__file__, 'r') as f:
        script_content = f.read()
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Save this script with the random filename
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved with random name: {random_filename}")
    
    # Call the REST API
    data = call_rest_api()
    
    if data:
        print("API Response:")
        print(json.dumps(data, indent=2))
    else:
        print("Failed to retrieve data from API")

if __name__ == "__main__":
    main()