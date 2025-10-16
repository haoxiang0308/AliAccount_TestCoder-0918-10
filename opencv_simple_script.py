import cv2
import numpy as np
import random
import string
import os

def load_and_display_image(image_path):
    """
    Load an image using OpenCV, skip display in headless environments,
    and save the script to a randomly named .py file
    """
    # Load the image
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    print(f"Image loaded successfully from {image_path}")
    print(f"Image shape: {img.shape}")
    
    # Check if running in a headless environment
    # If DISPLAY is not set, we're likely in a headless environment
    if not os.environ.get('DISPLAY'):
        print("Running in headless environment, skipping image display")
    else:
        try:
            # Display the image
            cv2.imshow('Loaded Image', img)
            
            # Wait for a key press and then close the window
            print("Press any key on the image window to close it...")
            cv2.waitKey(0)
            cv2.destroyAllWindows()
            print("Image displayed successfully")
        except cv2.error as e:
            print(f"Could not display image: {e}")
    
    # Generate a random filename
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    random_filename = f"{random_name}.py"
    
    # Get the content of this script
    script_content = '''import cv2
import numpy as np
import random
import string
import os

def load_and_display_image(image_path):
    """
    Load an image using OpenCV, skip display in headless environments,
    and save the script to a randomly named .py file
    """
    # Load the image
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    print(f"Image loaded successfully from {image_path}")
    print(f"Image shape: {img.shape}")
    
    # Check if running in a headless environment
    if not os.environ.get('DISPLAY'):
        print("Running in headless environment, skipping image display")
    else:
        try:
            # Display the image
            cv2.imshow('Loaded Image', img)
            
            # Wait for a key press and then close the window
            print("Press any key on the image window to close it...")
            cv2.waitKey(0)
            cv2.destroyAllWindows()
            print("Image displayed successfully")
        except cv2.error as e:
            print(f"Could not display image: {e}")
    
    # Generate a random filename
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    random_filename = f"{random_name}.py"
    
    # This would contain the same script content...
    print(f"Script saved to {random_filename}")

# Example usage
load_and_display_image("test_image.png")
'''

    # Save this script to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved to {random_filename}")

# Example usage
load_and_display_image("test_image.png")