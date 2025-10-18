from selenium import webdriver
from selenium.webdriver.common.by import By
import time
import random
import string

# Generate a random filename
random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'

# Create the Selenium test script content
test_script = '''from selenium import webdriver
from selenium.webdriver.common.by import By
import time

driver = webdriver.Chrome()
driver.get("https://www.google.com")
time.sleep(2)  # Wait for 2 seconds to see the page
driver.quit()
'''

# Write the test script to the randomly named file
with open(random_filename, 'w') as file:
    file.write(test_script)

print(f"Selenium test saved to {random_filename}")