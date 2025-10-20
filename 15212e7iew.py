from selenium import webdriver
import time

def selenium_test():
    # Initialize the webdriver
    driver = webdriver.Chrome()  # Make sure you have chromedriver in PATH or use WebDriver Manager
    
    try:
        # Open Google
        driver.get("https://www.google.com")
        
        # Wait for the page to load
        time.sleep(3)
        
        # Verify we're on the Google page
        assert "Google" in driver.title
        
        print("Successfully opened Google!")
        
    except Exception as e:
        print(f"An error occurred: {e}")
        
    finally:
        # Close the browser
        driver.quit()

if __name__ == "__main__":
    selenium_test()
