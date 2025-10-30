import random
import string
import os
import shutil

def generate_random_vba():
    # Read the original macro file
    with open('/workspace/format_excel_macro.bas', 'r') as f:
        macro_content = f.read()
    
    # Generate a random filename with .vba extension
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    random_filename = f"{random_name}.vba"
    
    # Write the macro content to the new random filename
    with open(f'/workspace/{random_filename}', 'w') as f:
        f.write(macro_content)
    
    print(f"VBA macro saved to: /workspace/{random_filename}")
    return random_filename

if __name__ == "__main__":
    random_vba_file = generate_random_vba()