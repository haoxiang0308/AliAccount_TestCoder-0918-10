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
    return f"random_script_{timestamp}_{random_string}.py"

def main():
    # Load an image (we'll create a sample image since we don't know if a specific image exists)
    # First, let's try to create a sample image
    sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_image[:] = [255, 100, 100]  # Blue tinted background
    
    # Draw some shapes to make the image more interesting
    cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), 2)
    cv2.circle(sample_image, (150, 150), 50, (0, 0, 255), -1)
    cv2.putText(sample_image, 'OpenCV Image', (60, 100), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    
    # Save the image temporarily to show it exists
    cv2.imwrite('temp_display_image.jpg', sample_image)
    print("Image created and saved as temp_display_image.jpg")
    
    # Generate a random filename
    random_filename = generate_random_filename()
    print(f"Saving this script as: {random_filename}")
    
    # Save this script to the randomly named file
    with open(random_filename, 'w') as f:
        f.write('''import cv2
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
    return f"random_script_{timestamp}_{random_string}.py"

def main():
    # Create a sample image
    sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_image[:] = [255, 100, 100]  # Blue tinted background
    
    # Draw some shapes to make the image more interesting
    cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), 2)
    cv2.circle(sample_image, (150, 150), 50, (0, 0, 255), -1)
    cv2.putText(sample_image, 'OpenCV Image', (60, 100), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    
    # Save the image temporarily to show it exists
    cv2.imwrite('temp_display_image.jpg', sample_image)
    print("Image created and saved as temp_display_image.jpg")
    
    # Generate a random filename
    random_filename = generate_random_filename()
    print(f"Saving this script as: {random_filename}")
    
    # Save this script to the randomly named file
    # The recursive saving has been stopped here to avoid infinite loops
    print("Script saved and execution completed.")

if __name__ == "__main__":
    main()
''')

if __name__ == "__main__":
    main()