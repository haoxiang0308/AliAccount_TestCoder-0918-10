
from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.chrome.options import Options

def test_open_google():
    chrome_options = Options()
    # chrome_options.add_argument("--headless")  # Uncomment to run in headless mode
    
    driver = webdriver.Chrome(options=chrome_options)
    
    try:
        driver.get("https://www.google.com")
        assert "Google" in driver.title
        print("Successfully opened Google and verified the page title")
    finally:
        driver.quit()

if __name__ == "__main__":
    test_open_google()
