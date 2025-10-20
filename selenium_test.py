import uuid
from selenium import webdriver
from selenium.webdriver.chrome.options import Options
import os

# Generate a random filename
random_filename = f"test_{str(uuid.uuid4())[:8]}.py"

# Create the Selenium test content
test_content = '''from selenium import webdriver
from selenium.webdriver.common.by import By
import time

# Initialize the Chrome driver
driver = webdriver.Chrome()

try:
    # Open Google
    driver.get("https://www.google.com")
    
    # Wait for a few seconds to see the page
    time.sleep(3)
    
    print("Google page opened successfully!")
    
finally:
    # Close the browser
    driver.quit()
'''

# Write the test content to the randomly named file
with open(random_filename, 'w') as f:
    f.write(test_content)

print(f"Selenium test saved to: {random_filename}")