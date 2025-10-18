import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(extension='.jpg'):
    """Generate a random filename with the given extension."""
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_string}{extension}"

def main():
    # Load an image
    image_path = 'sample_image.jpg'  # Using the sample image we created
    
    if not os.path.exists(image_path):
        print(f"Image {image_path} does not exist. Creating a sample image...")
        # Create a sample image if it doesn't exist
        img = np.zeros((300, 300, 3), dtype=np.uint8)
        img[:] = [255, 100, 0]  # Blue color
        cv2.imwrite(image_path, img)
    
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    print(f"Loaded image with shape: {img.shape}")
    
    # Skip display in headless environments
    print("Skipping image display (headless environment detected)...")
    print("Image loaded successfully and ready for saving with random filename...")
    
    # Generate a random filename
    random_filename = generate_random_filename('.jpg')
    
    # Save the image with the random filename
    success = cv2.imwrite(random_filename, img)
    
    if success:
        print(f"Image saved successfully as: {random_filename}")
    else:
        print(f"Failed to save image as: {random_filename}")

if __name__ == "__main__":
    main()