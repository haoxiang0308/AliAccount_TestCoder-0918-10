import cv2
import numpy as np
import os
import sys
from datetime import datetime
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"opencv_script_{timestamp}_{random_string}.py"

def main():
    # Load an image (you can replace this with your own image path)
    # For demonstration purposes, I'll create a simple colored image
    # If you have a specific image file, replace this section
    image = np.zeros((300, 300, 3), dtype=np.uint8)
    image[:] = [255, 100, 50]  # Blue=255, Green=100, Red=50 (BGR format)
    
    # Add some shapes to make the image more interesting
    cv2.rectangle(image, (50, 50), (250, 250), (0, 255, 0), 2)
    cv2.putText(image, 'OpenCV Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    
    # Display the image
    cv2.imshow('Loaded Image', image)
    print("Displaying image. Press any key in the image window to close it and continue...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()
    
    # Save the image to a file with a random name
    random_filename = generate_random_filename()
    
    # Since the requirement is to save the SCRIPT to a randomly named .py file,
    # I'll save this script content to a new .py file with random name
    script_content = '''import cv2
import numpy as np

# Load an image
image = cv2.imread('sample_image.jpg')  # Replace with your image path
if image is None:
    # Create a sample image if file doesn't exist
    image = np.zeros((300, 300, 3), dtype=np.uint8)
    image[:] = [255, 100, 50]  # Blue=255, Green=100, Red=50 (BGR format)
    cv2.rectangle(image, (50, 50), (250, 250), (0, 255, 0), 2)
    cv2.putText(image, 'OpenCV Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)

# Display the image
cv2.imshow('Loaded Image', image)
print("Displaying image. Press any key in the image window to close it and continue...")
cv2.waitKey(0)
cv2.destroyAllWindows()

# Save the processed image (not the script) to a file
cv2.imwrite('processed_output.jpg', image)
print("Image saved as 'processed_output.jpg'")
'''
    
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Python script saved to: {random_filename}")
    
    # Also save the actual image (not the script) with a random name
    image_random_name = f"output_image_{datetime.now().strftime('%Y%m%d_%H%M%S')}_{random.choices(string.ascii_lowercase + string.digits, k=6)[0]}.jpg"
    cv2.imwrite(image_random_name, image)
    print(f"Processed image saved as: {image_random_name}")

if __name__ == "__main__":
    main()