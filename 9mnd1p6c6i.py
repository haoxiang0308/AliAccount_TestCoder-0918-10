import time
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
