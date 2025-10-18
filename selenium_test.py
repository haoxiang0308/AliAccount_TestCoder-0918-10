import unittest
from selenium import webdriver
from selenium.webdriver.chrome.service import Service
from webdriver_manager.chrome import ChromeDriverManager
from selenium.webdriver.common.by import By
import uuid
import os


class GoogleTest(unittest.TestCase):
    
    def setUp(self):
        """Set up the webdriver with Chrome."""
        service = Service(ChromeDriverManager().install())
        self.driver = webdriver.Chrome(service=service)
        
    def test_open_google(self):
        """Test that opens Google and verifies the title."""
        driver = self.driver
        driver.get("https://www.google.com")
        
        # Verify that the page title contains "Google"
        self.assertIn("Google", driver.title)
        
        # Wait a bit to see the page
        driver.implicitly_wait(5)
        
    def tearDown(self):
        """Close the webdriver."""
        self.driver.quit()


if __name__ == "__main__":
    # Generate a random filename
    random_filename = f"test_{str(uuid.uuid4())[:8]}.py"
    
    # Save this script to the randomly named file
    with open(random_filename, 'w') as f:
        f.write('''import unittest
from selenium import webdriver
from selenium.webdriver.chrome.service import Service
from webdriver_manager.chrome import ChromeDriverManager
from selenium.webdriver.common.by import By
import uuid
import os


class GoogleTest(unittest.TestCase):
    
    def setUp(self):
        """Set up the webdriver with Chrome."""
        service = Service(ChromeDriverManager().install())
        self.driver = webdriver.Chrome(service=service)
        
    def test_open_google(self):
        """Test that opens Google and verifies the title."""
        driver = self.driver
        driver.get("https://www.google.com")
        
        # Verify that the page title contains "Google"
        self.assertIn("Google", driver.title)
        
        # Wait a bit to see the page
        driver.implicitly_wait(5)
        
    def tearDown(self):
        """Close the webdriver."""
        self.driver.quit()


if __name__ == "__main__":
    unittest.main()
''')
    
    print(f"Selenium test saved to: {random_filename}")
    unittest.main()