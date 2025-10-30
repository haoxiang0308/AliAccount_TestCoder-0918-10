from selenium import webdriver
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
