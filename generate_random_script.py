import random
import string
import os

# Read the original PyMongo script
with open('pymongo_script.py', 'r') as original_file:
    script_content = original_file.read()

# Generate a random filename with .py extension
random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'

# Write the content to the new random filename
with open(random_filename, 'w') as new_file:
    new_file.write(script_content)

print(f"PyMongo script saved to: {random_filename}")