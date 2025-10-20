from selenium import webdriver
from selenium.webdriver.common.by import By
import time
import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def create_selenium_test_file():
    # Generate the Selenium test code
    selenium_code = '''from selenium import webdriver
import time

def selenium_test():
    # Initialize the webdriver
    driver = webdriver.Chrome()  # Make sure you have chromedriver in PATH or use WebDriver Manager
    
    try:
        # Open Google
        driver.get("https://www.google.com")
        
        # Wait for the page to load
        time.sleep(3)
        
        # Verify we're on the Google page
        assert "Google" in driver.title
        
        print("Successfully opened Google!")
        
    except Exception as e:
        print(f"An error occurred: {e}")
        
    finally:
        # Close the browser
        driver.quit()

if __name__ == "__main__":
    selenium_test()
'''
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Write the code to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(selenium_code)
    
    print(f"Selenium test saved to: {random_filename}")
    return random_filename

if __name__ == "__main__":
    create_selenium_test_file()