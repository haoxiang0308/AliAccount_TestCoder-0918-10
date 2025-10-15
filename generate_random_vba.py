import os
import random
import string

def generate_random_vba_filename():
    """Generate a random .vba filename"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"macro_{random_string}.vba"

def copy_vba_with_random_name(source_file, destination_dir="."):
    """Copy the VBA macro to a new file with a random name"""
    # Read the original VBA macro
    with open(source_file, 'r') as f:
        vba_content = f.read()
    
    # Generate a random filename
    random_filename = generate_random_vba_filename()
    destination_path = os.path.join(destination_dir, random_filename)
    
    # Write the content to the new file
    with open(destination_path, 'w') as f:
        f.write(vba_content)
    
    print(f"VBA macro saved to: {destination_path}")
    return destination_path

# Copy the original VBA macro to a new file with random name
source_file = "format_excel_macro.vba"
random_vba_file = copy_vba_with_random_name(source_file)
print(f"Randomly named VBA file created: {random_vba_file}")