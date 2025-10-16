import requests
import json
import random
import string

def call_rest_api():
    """
    Calls a REST API and returns the response
    """
    # Using JSONPlaceholder as a demo API
    url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        # Make a GET request to the API
        response = requests.get(url)
        
        # Raise an exception for bad status codes
        response.raise_for_status()
        
        # Return the JSON response
        return response.json()
        
    except requests.exceptions.RequestException as e:
        print(f"Error making API request: {e}")
        return None

def save_to_random_file(content):
    """
    Saves the given content to a randomly named .py file
    """
    # Generate a random filename with 10 random characters
    random_chars = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    filename = f"{random_chars}.py"
    
    with open(filename, 'w') as file:
        file.write(content)
    
    print(f"Content saved to {filename}")
    return filename

if __name__ == "__main__":
    # Call the API
    api_data = call_rest_api()
    
    if api_data:
        print("API Response:")
        print(json.dumps(api_data, indent=2))
        
        # Create a Python script with the API data
        script_content = f'''# Python script with API data
import json

# API response data
api_response = {repr(api_data)}

# Print the API response
print("API Response:")
print(json.dumps(api_response, indent=2))
'''
        
        # Save the script to a randomly named file
        random_filename = save_to_random_file(script_content)
        print(f"Script saved as: {random_filename}")
    else:
        print("Failed to retrieve data from the API")