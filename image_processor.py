import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(extension='.jpg'):
    """Generate a random filename with the specified extension."""
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return random_name + extension

def main():
    # Create a sample image if no image exists
    sample_image_path = 'sample_image.jpg'
    if not os.path.exists(sample_image_path):
        # Create a sample image with OpenCV
        sample_img = np.zeros((300, 300, 3), dtype=np.uint8)
        sample_img[:] = [255, 100, 0]  # Blue color background
        cv2.rectangle(sample_img, (50, 50), (250, 250), (0, 255, 0), -1)  # Green rectangle
        cv2.putText(sample_img, 'Sample', (90, 170), cv2.FONT_HERSHEY_SIMPLEX, 1, (0, 0, 0), 2)
        cv2.imwrite(sample_image_path, sample_img)
        print(f"Created sample image: {sample_image_path}")
    
    # Load an image
    image = cv2.imread(sample_image_path)
    
    if image is None:
        print(f"Could not load image from {sample_image_path}")
        return
    
    # Skip displaying the image since there might not be a GUI available
    print("Image loaded successfully (skipping display in non-GUI environment)")
    
    # Generate a random filename and save the image
    random_filename = generate_random_filename('.jpg')
    cv2.imwrite(random_filename, image)
    print(f"Image saved as: {random_filename}")

if __name__ == "__main__":
    main()