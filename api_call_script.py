#!/usr/bin/env python3
"""
A Python script that calls a REST API using the requests library.
This script demonstrates how to make GET requests to a REST API,
handle the response, and save the data.
"""

import requests
import json
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension."""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

def call_rest_api(url):
    """
    Call a REST API and return the response.
    
    Args:
        url (str): The API endpoint URL
    
    Returns:
        dict: JSON response from the API
    """
    try:
        # Make a GET request to the API
        response = requests.get(url)
        
        # Raise an exception for bad status codes
        response.raise_for_status()
        
        # Return the JSON response
        return response.json()
    
    except requests.exceptions.RequestException as e:
        print(f"Error occurred while calling the API: {e}")
        return None

def save_data_to_file(data, filename):
    """
    Save the API response data to a file.
    
    Args:
        data (dict): Data to save
        filename (str): Name of the file to save to
    """
    try:
        with open(filename, 'w') as file:
            json.dump(data, file, indent=2)
        print(f"Data successfully saved to {filename}")
    except Exception as e:
        print(f"Error occurred while saving file: {e}")

def main():
    """Main function to execute the API call and save the response."""
    # Using JSONPlaceholder as a sample API
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    
    print(f"Calling API: {api_url}")
    
    # Call the API
    api_response = call_rest_api(api_url)
    
    if api_response:
        print("API call successful!")
        print(f"Response: {json.dumps(api_response, indent=2)}")
        
        # Generate a random filename
        random_filename = generate_random_filename()
        print(f"Generated random filename: {random_filename}")
        
        # Save the response to the randomly named file
        save_data_to_file(api_response, random_filename)
        
        print(f"Script completed. Response saved to {random_filename}")
    else:
        print("API call failed!")

if __name__ == "__main__":
    main()