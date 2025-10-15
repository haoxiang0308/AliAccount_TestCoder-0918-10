import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

# Create the test script content
test_script_content = '''import time
from selenium import webdriver
from selenium.webdriver.firefox.options import Options

# Set up Firefox options
firefox_options = Options()
firefox_options.add_argument("--headless")  # Run in headless mode

# Initialize the Firefox driver
driver = webdriver.Firefox(options=firefox_options)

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