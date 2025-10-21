import cv2
import numpy as np
import os
import random
import string

def load_and_process_image(image_path):
    """
    Load an image using OpenCV (without displaying in headless environment), and return the image object
    """
    # Load the image
    image = cv2.imread(image_path)
    
    if image is None:
        print(f"Error: Could not load image from {image_path}")
        return None
    
    # Print image information instead of displaying in headless environment
    height, width, channels = image.shape
    print(f"Image loaded successfully: {width}x{height}, {channels} channels")
    
    return image

def generate_random_filename(extension=".py"):
    """
    Generate a random filename with the given extension
    """
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{extension}"

def main():
    # For this example, we'll create a simple test image if no image exists
    # In a real scenario, you'd provide an actual image path
    test_image_path = "test_image.jpg"
    
    # Create a sample image if it doesn't exist
    if not os.path.exists(test_image_path):
        sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
        sample_image[:] = [255, 100, 0]  # Blue color
        cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), 3)  # Green rectangle
        cv2.putText(sample_image, 'TEST', (100, 150), cv2.FONT_HERSHEY_SIMPLEX, 2, (255, 255, 255), 3)
        cv2.imwrite(test_image_path, sample_image)
        print(f"Created test image: {test_image_path}")
    
    # Load and process the image
    image = load_and_process_image(test_image_path)
    
    if image is not None:
        # Generate a random filename
        random_filename = generate_random_filename()
        print(f"Saving this script with random name: {random_filename}")
        
        # Read the current script content
        with open(__file__, 'r') as f:
            script_content = f.read()
        
        # Write the script content to the new file with random name
        with open(random_filename, 'w') as f:
            f.write(script_content)
        
        print(f"Script saved as: {random_filename}")

if __name__ == "__main__":
    main()