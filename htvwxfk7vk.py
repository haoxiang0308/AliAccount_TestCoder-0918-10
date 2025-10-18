from selenium import webdriver
from selenium.webdriver.common.by import By
import time

driver = webdriver.Chrome()
driver.get("https://www.google.com")
time.sleep(2)  # Wait for 2 seconds to see the page
driver.quit()
