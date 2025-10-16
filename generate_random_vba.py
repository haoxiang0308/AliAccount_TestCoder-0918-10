import os
import random
import string
import shutil

# Generate a random filename with .vba extension
def generate_random_filename():
    # Create a random name with 10 characters
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_name}.vba"

# Source file
source_file = "format_excel_macro.bas"

# Generate random filename
random_filename = generate_random_filename()

# Copy the file with the random name
shutil.copy(source_file, random_filename)

print(f"VBA macro saved to: {random_filename}")