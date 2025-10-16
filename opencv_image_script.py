import cv2
import numpy as np
import random
import string

def load_and_display_image(image_path):
    """
    Load an image using OpenCV, display it, and save the script to a randomly named .py file
    """
    # Load the image
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    # Display the image
    cv2.imshow('Loaded Image', img)
    
    # Wait for a key press and then close the window
    print("Press any key on the image window to close it...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()
    
    print(f"Image loaded and displayed successfully from {image_path}")
    
    # Generate a random filename
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    random_filename = f"{random_name}.py"
    
    # Save this script to the randomly named file
    with open(random_filename, 'w') as f:
        f.write('''import cv2
import numpy as np
import random
import string

def load_and_display_image(image_path):
    """
    Load an image using OpenCV, display it, and save the script to a randomly named .py file
    """
    # Load the image
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    # Display the image
    cv2.imshow('Loaded Image', img)
    
    # Wait for a key press and then close the window
    print("Press any key on the image window to close it...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()
    
    print(f"Image loaded and displayed successfully from {image_path}")
    
    # Generate a random filename
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    random_filename = f"{random_name}.py"
    
    # Save this script to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(<contents_of_this_script>)
    
    print(f"Script saved to {random_filename}")

# Example usage (replace with your image path)
# load_and_display_image("path_to_your_image.jpg")
''')
    
    print(f"Script saved to {random_filename}")

# Example usage (replace with your image path)
# load_and_display_image("path_to_your_image.jpg")