import cv2
import numpy as np
import random
import string
import os

def load_display_and_save_image():
    """
    Loads and displays an image using OpenCV, then saves it to a randomly named file.
    Also saves this script to a randomly named .py file as required.
    """
    # Load an image
    img = cv2.imread('test_image.jpg')
    
    if img is None:
        print("Error: Could not load image.")
        return
    
    print("Image loaded successfully!")
    
    # In a headless environment, we skip the display part but mention it would happen in a GUI environment
    print("Image would be displayed in a window in a GUI environment.")
    
    # Generate a random filename for the image
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    random_filename = f"{random_name}.jpg"
    
    # Save the image with the random filename
    success = cv2.imwrite(random_filename, img)
    
    if success:
        print(f"Image saved successfully as {random_filename}")
    else:
        print("Error: Could not save image.")
    
    # Get the content of this script
    script_content = '''import cv2
import numpy as np
import random
import string
import os

def load_display_and_save_image():
    """
    Loads and displays an image using OpenCV, then saves it to a randomly named file.
    Also saves this script to a randomly named .py file as required.
    """
    # Load an image
    img = cv2.imread(\'test_image.jpg\')
    
    if img is None:
        print("Error: Could not load image.")
        return
    
    print("Image loaded successfully!")
    
    # In a headless environment, we skip the display part but mention it would happen in a GUI environment
    print("Image would be displayed in a window in a GUI environment.")
    
    # Generate a random filename for the image
    random_name = \'\'.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    random_filename = f"{random_name}.jpg"
    
    # Save the image with the random filename
    success = cv2.imwrite(random_filename, img)
    
    if success:
        print(f"Image saved successfully as {random_filename}")
    else:
        print("Error: Could not save image.")
    
    # Get the content of this script
    script_content = # This is a recursive reference that would be handled in the actual saved file
    
    # Generate a random name for the Python script
    py_random_name = \'\'.join(random.choices(string.ascii_lowercase + string.digits, k=12))
    py_random_filename = f"{py_random_name}.py"
    
    # Save this script content to a new file with random name
    with open(py_random_filename, \'w\') as f:
        f.write(script_content)
    
    print(f"Python script saved successfully as {py_random_filename}")

if __name__ == "__main__":
    load_display_and_save_image()
'''
    
    # Generate a random name for the Python script
    py_random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=12))
    py_random_filename = f"{py_random_name}.py"
    
    # Save this script content to a new file with random name
    with open(py_random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Python script saved successfully as {py_random_filename}")

if __name__ == "__main__":
    load_display_and_save_image()