import cv2
import numpy as np
import os
import random
import string

def generate_random_filename():
    """Generate a random filename with .jpg extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.jpg"

def main():
    # Load the previously created image
    existing_images = [f for f in os.listdir('/workspace') if f.endswith('.jpg')]
    
    if existing_images:
        # Use one of the existing images
        img_path = os.path.join('/workspace', existing_images[0])
        img = cv2.imread(img_path)
        
        if img is not None:
            print(f"Image loaded successfully from: {img_path}")
            print(f"Image shape: {img.shape}")
            print(f"Image dtype: {img.dtype}")
        else:
            print("Could not load existing image, creating a new one...")
            # Create a sample image if loading failed
            img = np.zeros((300, 300, 3), dtype=np.uint8)
            img[:] = [255, 100, 50]  # Blue background
            cv2.rectangle(img, (50, 50), (250, 150), (0, 255, 0), -1)  # Green rectangle
            cv2.circle(img, (150, 200), 40, (0, 0, 255), -1)  # Red circle
    else:
        print("No existing images found, creating a new one...")
        # Create a sample image if no existing images found
        img = np.zeros((300, 300, 3), dtype=np.uint8)
        img[:] = [255, 100, 50]  # Blue background
        cv2.rectangle(img, (50, 50), (250, 150), (0, 255, 0), -1)  # Green rectangle
        cv2.circle(img, (150, 200), 40, (0, 0, 255), -1)  # Red circle

    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Save the image with the random filename
    success = cv2.imwrite(random_filename, img)
    
    if success:
        print(f"Image saved successfully as: {random_filename}")
    else:
        print("Failed to save the image")

if __name__ == "__main__":
    main()