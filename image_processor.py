import cv2
import numpy as np
import random
import string
import os

def process_image():
    """
    Loads an image, displays it (if possible), and saves it with a randomly generated filename.
    Also saves this script to a randomly named .py file.
    """
    # Load an image
    img = cv2.imread('test_image.jpg')
    
    if img is None:
        print("Error: Could not load image.")
        return
    
    print("Image loaded successfully!")
    
    # Try to display the image (will work only in environments with GUI support)
    try:
        cv2.imshow('Loaded Image', img)
        print("Press any key on the image window to continue...")
        cv2.waitKey(1)  # Small wait to allow GUI to update
        cv2.destroyAllWindows()
    except cv2.error:
        print("Display not available in this environment (headless), skipping display...")
    
    # Generate a random filename for the image
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    random_filename = f"{random_name}.jpg"
    
    # Save the image with the random filename
    success = cv2.imwrite(random_filename, img)
    
    if success:
        print(f"Image saved successfully as {random_filename}")
    else:
        print("Error: Could not save image.")
    
    # Now, save this script itself with a random .py filename
    script_content = '''import cv2
import numpy as np
import random
import string
import os

def process_image():
    """
    Loads an image, displays it (if possible), and saves it with a randomly generated filename.
    Also saves this script to a randomly named .py file.
    """
    # Load an image
    img = cv2.imread(\'test_image.jpg\')
    
    if img is None:
        print("Error: Could not load image.")
        return
    
    print("Image loaded successfully!")
    
    # Try to display the image (will work only in environments with GUI support)
    try:
        cv2.imshow(\'Loaded Image\', img)
        print("Press any key on the image window to continue...")
        cv2.waitKey(1)  # Small wait to allow GUI to update
        cv2.destroyAllWindows()
    except cv2.error:
        print("Display not available in this environment (headless), skipping display...")
    
    # Generate a random filename for the image
    random_name = \'\'.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    random_filename = f"{random_name}.jpg"
    
    # Save the image with the random filename
    success = cv2.imwrite(random_filename, img)
    
    if success:
        print(f"Image saved successfully as {random_filename}")
    else:
        print("Error: Could not save image.")
    
    # Now, save this script itself with a random .py filename
    script_content = # This would be recursive, so we skip this part in the copy
    
if __name__ == "__main__":
    process_image()
'''
    
    # Generate a random name for the Python script
    py_random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=12))
    py_random_filename = f"{py_random_name}.py"
    
    # Save this script content to a new file with random name
    with open(py_random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Python script saved successfully as {py_random_filename}")

if __name__ == "__main__":
    process_image()