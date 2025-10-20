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
    # Create a sample image if no image exists
    sample_img = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_img[:] = [255, 100, 50]  # Blue background
    
    # Draw some shapes to make the image more interesting
    cv2.rectangle(sample_img, (50, 50), (250, 150), (0, 255, 0), -1)  # Green rectangle
    cv2.circle(sample_img, (150, 200), 40, (0, 0, 255), -1)  # Red circle
    
    # In a headless environment, we'll skip the display but still process the image
    print("Image loaded/created successfully")
    print(f"Image shape: {sample_img.shape}")
    print(f"Image dtype: {sample_img.dtype}")
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Save the image with the random filename
    success = cv2.imwrite(random_filename, sample_img)
    
    if success:
        print(f"Image saved successfully as: {random_filename}")
    else:
        print("Failed to save the image")

if __name__ == "__main__":
    main()