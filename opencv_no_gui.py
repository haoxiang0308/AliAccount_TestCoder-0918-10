import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(extension=".py"):
    """Generate a random filename with the specified extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return random_name + extension

def load_save_image(image_path=None):
    """
    Load an image (if possible) and save this script with a random name.
    
    If no image is provided, create a simple colored image for demonstration.
    Skip GUI display since this environment may not support it.
    """
    # If no image path is provided, create a sample image
    if image_path is None:
        # Create a sample image (300x300 blue square)
        img = np.zeros((300, 300, 3), dtype=np.uint8)
        img[:, :] = [255, 0, 0]  # Blue color
        print("Created a sample blue image for demonstration")
    else:
        # Load the image from the provided path
        img = cv2.imread(image_path)
        
        if img is None:
            print(f"Could not load image from {image_path}")
            # Create a sample image instead
            img = np.zeros((300, 300, 3), dtype=np.uint8)
            img[:, :] = [255, 0, 0]  # Blue color
            print("Created a sample blue image for demonstration")
    
    # Print image information instead of displaying it
    print(f"Image shape: {img.shape}")
    print(f"Image data type: {img.dtype}")
    
    # Generate a random filename for this script
    random_filename = generate_random_filename(".py")
    
    # Read the current script content
    with open(__file__, 'r') as f:
        script_content = f.read()
    
    # Write the script content to the new file with random name
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved as: {random_filename}")
    return random_filename

if __name__ == "__main__":
    # You can specify an image path here, or leave as None to use a generated image
    saved_filename = load_save_image()  # Use None for sample image, or provide a path like "image.jpg"
    print(f"Process completed. Script saved as {saved_filename}")