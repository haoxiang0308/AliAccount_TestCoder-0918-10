import requests
import json
import random
import string
import os

def call_rest_api():
    """
    Calls a REST API and displays the response
    """
    # Example API - JSONPlaceholder (a fake REST API for testing)
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        # Make a GET request to the API
        response = requests.get(api_url)
        
        # Check if the request was successful
        if response.status_code == 200:
            print("API call successful!")
            print("Response data:")
            print(json.dumps(response.json(), indent=2))
            return response.json()
        else:
            print(f"API call failed with status code: {response.status_code}")
            return None
            
    except requests.exceptions.RequestException as e:
        print(f"An error occurred: {e}")
        return None

def save_script_with_random_name():
    """
    Creates a new Python script that calls a REST API with a randomly generated name
    """
    # Generate a random filename with .py extension
    random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.py'
    
    # Content for the new script that calls a REST API
    new_script_content = '''import requests
import json

def call_rest_api():
    """
    Calls a REST API and displays the response
    """
    # Example API - JSONPlaceholder (a fake REST API for testing)
    api_url = "https://jsonplaceholder.typicode.com/users/1"
    
    try:
        # Make a GET request to the API
        response = requests.get(api_url)
        
        # Check if the request was successful
        if response.status_code == 200:
            print("API call successful!")
            print("Response data:")
            print(json.dumps(response.json(), indent=2))
            return response.json()
        else:
            print(f"API call failed with status code: {response.status_code}")
            return None
            
    except requests.exceptions.RequestException as e:
        print(f"An error occurred: {e}")
        return None

if __name__ == "__main__":
    call_rest_api()
'''
    
    # Write the new script content to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(new_script_content)
    
    print(f"New API script saved as: {random_filename}")
    return random_filename

if __name__ == "__main__":
    call_rest_api()
    save_script_with_random_name()