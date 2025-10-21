import random
import string
import os

def generate_random_vba_filename():
    """Generate a random .vba filename"""
    # Generate a random string of 10 characters
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_string}.vba"

def copy_vba_content_to_random_file():
    """Copy the VBA content to a randomly named file"""
    # Read the original VBA content
    with open('format_excel_sheet.vba', 'r') as original_file:
        vba_content = original_file.read()
    
    # Generate a random filename
    random_filename = generate_random_vba_filename()
    
    # Write the content to the new random filename
    with open(random_filename, 'w') as random_file:
        random_file.write(vba_content)
    
    print(f"VBA macro saved to randomly named file: {random_filename}")
    return random_filename

if __name__ == "__main__":
    random_vba_file = copy_vba_content_to_random_file()