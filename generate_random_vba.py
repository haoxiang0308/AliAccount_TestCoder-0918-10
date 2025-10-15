import random
import string
import os
import shutil

def generate_random_vba_filename():
    """Generate a random .vba filename"""
    # Create a random name with 10 random characters
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.vba"

def copy_vba_macro():
    """Copy the VBA macro to a randomly named file"""
    # Source file
    source_file = "format_excel_macro.vba"
    
    # Generate random filename
    random_filename = generate_random_vba_filename()
    
    # Copy the file with the new random name
    shutil.copy(source_file, random_filename)
    
    print(f"VBA macro saved to randomly named file: {random_filename}")
    return random_filename

if __name__ == "__main__":
    copy_vba_macro()