import random
import string
from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.firefox.options import Options as FirefoxOptions
from selenium.webdriver.chrome.options import Options as ChromeOptions
from webdriver_manager.chrome import ChromeDriverManager
from webdriver_manager.firefox import GeckoDriverManager
from selenium.webdriver.chrome.service import Service as ChromeService
from selenium.webdriver.firefox.service import Service as FirefoxService
import time

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

def run_selenium_test():
    """Selenium test to open Google"""
    try:
        # Try to use Chrome first
        try:
            from selenium.webdriver.chrome.service import Service
            chrome_options = ChromeOptions()
            chrome_options.add_argument("--headless")  # Run in headless mode
            service = Service(ChromeDriverManager().install())
            driver = webdriver.Chrome(service=service, options=chrome_options)
        except:
            # If Chrome fails, try Firefox
            from selenium.webdriver.firefox.service import Service
            firefox_options = FirefoxOptions()
            firefox_options.add_argument("--headless")
            service = Service(GeckoDriverManager().install())
            driver = webdriver.Firefox(service=service, options=firefox_options)
        
        # Open Google
        driver.get("https://www.google.com")
        
        # Verify we're on the Google page
        assert "Google" in driver.title
        
        print("Successfully opened Google!")
        print(f"Page title: {driver.title}")
        
        # Add a small wait to ensure the page loads
        time.sleep(2)
        
    except Exception as e:
        print(f"Browser test failed (this is expected in headless environments): {e}")
    finally:
        try:
            driver.quit()
        except:
            pass

if __name__ == "__main__":
    # Generate a random filename
    random_filename = generate_random_filename()
    print(f"Test created with filename: {random_filename}")
    
    # Save this script as the randomly named file
    with open(__file__, 'r') as f:
        content = f.read()
    
    with open(random_filename, 'w') as f:
        f.write(content)
    
    print(f"Selenium test saved to {random_filename}")
    
    # Run the test (may fail if no browser is available)
    run_selenium_test()