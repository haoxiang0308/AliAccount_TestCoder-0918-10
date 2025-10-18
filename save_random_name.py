import random
import string
import os

def generate_random_filename(extension=".py"):
    """Generate a random filename with the given extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return random_name + extension

def save_script_with_random_name(source_file, target_dir="./"):
    """Read a source file and save it with a random name"""
    # Read the source file
    with open(source_file, 'r') as f:
        content = f.read()
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Create the full path for the new file
    target_path = os.path.join(target_dir, random_filename)
    
    # Write the content to the new file
    with open(target_path, 'w') as f:
        f.write(content)
    
    print(f"File saved as: {target_path}")
    return target_path

if __name__ == "__main__":
    # Save the API script with a random name
    save_script_with_random_name("api_script.py", "./")