import unittest
from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.chrome.service import Service
from selenium.webdriver.chrome.options import Options
from webdriver_manager.chrome import ChromeDriverManager
import random
import string
import os


class GoogleTest(unittest.TestCase):
    
    def setUp(self):
        # Set up Chrome options
        chrome_options = Options()
        chrome_options.add_argument("--headless")  # Run in headless mode (no GUI)
        chrome_options.add_argument("--no-sandbox")
        chrome_options.add_argument("--disable-dev-shm-usage")
        
        # Set up the Chrome driver with webdriver-manager
        service = Service(ChromeDriverManager().install())
        self.driver = webdriver.Chrome(service=service, options=chrome_options)
        self.driver.implicitly_wait(10)
    
    def test_open_google(self):
        # Open Google
        self.driver.get("https://www.google.com")
        
        # Verify that the page title contains "Google"
        self.assertIn("Google", self.driver.title)
        print("Successfully opened Google and verified the page title.")
    
    def tearDown(self):
        # Close the browser
        self.driver.quit()


if __name__ == "__main__":
    # Generate a random filename
    random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + ".py"
    
    # Save this script to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(open(__file__).read())
    
    print(f"Selenium test saved to: {random_filename}")
    
    # Run the test
    unittest.main()