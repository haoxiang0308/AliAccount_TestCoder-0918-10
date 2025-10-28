from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.chrome.options import Options
from webdriver_manager.chrome import ChromeDriverManager
from selenium.webdriver.chrome.service import Service
import time
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

def run_selenium_test():
    # Set up Chrome options
    chrome_options = Options()
    chrome_options.add_argument("--headless")  # Run in headless mode for testing
    
    # Setup Chrome driver with webdriver-manager
    service = Service(ChromeDriverManager().install())
    
    # Initialize the driver
    driver = webdriver.Chrome(service=service, options=chrome_options)
    
    try:
        # Open Google
        driver.get("https://www.google.com")
        
        # Verify we're on the Google page
        assert "Google" in driver.title
        
        print("Successfully opened Google!")
        print(f"Page title: {driver.title}")
        
        # Add a small wait to ensure the page loads
        time.sleep(2)
        
    finally:
        # Close the browser
        driver.quit()

if __name__ == "__main__":
    # Generate a random filename
    random_filename = generate_random_filename()
    print(f"Saving test to: {random_filename}")
    
    # Read this file's content
    with open(__file__, 'r') as f:
        content = f.read()
    
    # Write the content to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(content)
    
    print(f"Test saved to {random_filename}")
    
    # Run the test
    run_selenium_test()