import random
import string
from selenium import webdriver
from selenium.webdriver.firefox.service import Service
from selenium.webdriver.common.by import By
from selenium.webdriver.firefox.options import Options
from webdriver_manager.firefox import GeckoDriverManager
import time

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def selenium_test():
    # Set up Firefox options
    firefox_options = Options()
    firefox_options.add_argument("--headless")  # Run in headless mode
    
    # Setup GeckoDriver with webdriver-manager
    service = Service(GeckoDriverManager().install())
    
    # Initialize the Firefox driver
    driver = webdriver.Firefox(service=service, options=firefox_options)
    
    try:
        # Open Google
        driver.get("https://www.google.com")
        
        # Wait for the page to load
        time.sleep(2)
        
        # Verify that the page title contains "Google"
        assert "Google" in driver.title
        print("Successfully opened Google and verified the page title")
        
        # Create the test script content
        test_script_content = '''import time
from selenium import webdriver
from selenium.webdriver.firefox.options import Options
from selenium.webdriver.firefox.service import Service
from webdriver_manager.firefox import GeckoDriverManager

# Set up Firefox options
firefox_options = Options()
firefox_options.add_argument("--headless")

# Setup GeckoDriver with webdriver-manager
service = Service(GeckoDriverManager().install())

# Initialize the Firefox driver
driver = webdriver.Firefox(service=service, options=firefox_options)

try:
    # Open Google
    driver.get("https://www.google.com")
    
    # Wait for the page to load
    time.sleep(2)
    
    # Verify that the page title contains "Google"
    assert "Google" in driver.title
    print("Successfully opened Google and verified the page title")
    
finally:
    # Close the browser
    driver.quit()
'''
        
        # Generate a random filename
        random_filename = generate_random_filename()
        
        # Write the test script to the randomly named file
        with open(random_filename, 'w') as f:
            f.write(test_script_content)
        
        print(f"Test script saved to {random_filename}")
        
    finally:
        # Close the browser
        driver.quit()

if __name__ == "__main__":
    selenium_test()