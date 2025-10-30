import random
import string

def create_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

# Create the content for the Selenium test
selenium_test_content = '''from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.chrome.options import Options
import time

def main():
    # Set up Chrome options
    chrome_options = Options()
    chrome_options.add_argument("--headless")  # Run in background
    chrome_options.add_argument("--no-sandbox")
    chrome_options.add_argument("--disable-dev-shm-usage")
    
    # Initialize the driver
    driver = webdriver.Chrome(options=chrome_options)
    
    try:
        # Open Google
        driver.get("https://www.google.com")
        print(f"Successfully opened Google. Title: {driver.title}")
        
        # Wait a bit to ensure page loads
        time.sleep(2)
        
        # Verify we're on the correct page
        assert "Google" in driver.title
        
        print("Selenium test completed successfully!")
        
    finally:
        # Close the browser
        driver.quit()

if __name__ == "__main__":
    main()
'''

# Generate a random filename
random_filename = create_random_filename()

# Write the Selenium test to the randomly named file
with open(random_filename, 'w') as f:
    f.write(selenium_test_content)

print(f"Selenium test saved to: {random_filename}")