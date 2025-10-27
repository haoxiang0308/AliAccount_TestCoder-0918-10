import random
import string
import os

def generate_random_filename(extension=".py", length=10):
    """Generate a random filename with the specified extension"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=length))
    return f"{random_string}{extension}"

def save_script_to_random_file():
    """Save the API script to a randomly named .py file"""
    # Read the content of the API script
    with open('/workspace/api_script.py', 'r') as f:
        script_content = f.read()
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Create the full path for the new file
    new_file_path = os.path.join('/workspace', random_filename)
    
    # Write the content to the new file
    with open(new_file_path, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved to randomly named file: {new_file_path}")
    return new_file_path

if __name__ == "__main__":
    save_script_to_random_file()