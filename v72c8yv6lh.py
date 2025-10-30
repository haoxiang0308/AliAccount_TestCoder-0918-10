import cv2
import numpy as np
import random
import string
import os

def load_and_save_image_with_random_name(image_path):
    """
    Load an image and save it with a random name
    """
    # Load the image
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return None
    
    # Generate a random filename
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    output_filename = f"{random_name}.jpg"
    
    # Save the image with the random name
    success = cv2.imwrite(output_filename, img)
    
    if success:
        print(f"Image saved as: {output_filename}")
        return output_filename
    else:
        print("Failed to save image")
        return None

# Example usage
if __name__ == "__main__":
    # For this example, we'll create a simple test image since we don't know what images are available
    # Create a simple colored image for testing
    test_img = np.zeros((300, 300, 3), dtype=np.uint8)
    test_img[:] = [255, 100, 0]  # Blue background
    
    # Draw some shapes to make it more interesting
    cv2.rectangle(test_img, (50, 50), (250, 250), (0, 255, 0), 3)
    cv2.circle(test_img, (150, 150), 50, (0, 0, 255), -1)
    
    # Save the test image
    test_image_path = "test_image.jpg"
    cv2.imwrite(test_image_path, test_img)
    
    # Now process the image
    result_filename = load_and_save_image_with_random_name(test_image_path)
    
    # Clean up the test image
    if os.path.exists(test_image_path):
        os.remove(test_image_path)
    
    if result_filename and os.path.exists(result_filename):
        print(f"Successfully created {result_filename} with random name")
        os.remove(result_filename)  # Clean up the randomly named file after testing