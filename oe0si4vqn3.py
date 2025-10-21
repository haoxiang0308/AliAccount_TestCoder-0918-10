from selenium import webdriver
from selenium.webdriver.common.by import By
import time

# Initialize the Chrome driver
driver = webdriver.Chrome()

try:
    # Open Google
    driver.get("https://www.google.com")
    
    # Wait for the page to load
    time.sleep(3)
    
    # Print the title of the page
    print("Page title:", driver.title)
    
    # You can add more interactions here if needed
    
finally:
    # Close the browser
    driver.quit()
