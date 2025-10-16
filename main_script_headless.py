import cv2
import numpy as np
import random
import string

def load_and_save_image():
    """
    Loads an image and saves it with a randomly generated filename.
    (Skips display since we're in a headless environment)
    """
    # Load an image
    img = cv2.imread('test_image.jpg')
    
    if img is None:
        print("Error: Could not load image.")
        return
    
    print("Image loaded successfully!")
    
    # Generate a random filename
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    random_filename = f"{random_name}.jpg"
    
    # Save the image with the random filename
    success = cv2.imwrite(random_filename, img)
    
    if success:
        print(f"Image saved successfully as {random_filename}")
    else:
        print("Error: Could not save image.")

if __name__ == "__main__":
    load_and_save_image()