import os
import random
import string
from selenium import webdriver
from selenium.webdriver.chrome.options import Options

def create_selenium_test():
    # Create a Selenium test script content
    test_content = '''import unittest
from selenium import webdriver
from selenium.webdriver.chrome.options import Options
from selenium.webdriver.common.by import By
from webdriver_manager.chrome import ChromeDriverManager
from selenium.webdriver.chrome.service import Service
import time

class GoogleTest(unittest.TestCase):
    
    def setUp(self):
        chrome_options = Options()
        chrome_options.add_argument("--headless")  # Run in headless mode
        service = Service(ChromeDriverManager().install())
        self.driver = webdriver.Chrome(service=service, options=chrome_options)
        self.driver.implicitly_wait(10)

    def test_open_google(self):
        driver = self.driver
        driver.get("https://www.google.com")
        self.assertIn("Google", driver.title)
        print("Successfully opened Google and verified the title")

    def tearDown(self):
        self.driver.quit()

if __name__ == "__main__":
    unittest.main()
'''
    
    # Generate a random filename
    random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
    
    # Write the test content to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(test_content)
    
    print(f"Selenium test saved to: {random_filename}")
    return random_filename

if __name__ == "__main__":
    create_selenium_test()