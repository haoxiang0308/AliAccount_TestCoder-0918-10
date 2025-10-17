import cv2
import numpy as np

# Load an image
image = cv2.imread('sample_image.jpg')  # Replace with your image path
if image is None:
    # Create a sample image if file doesn't exist
    image = np.zeros((300, 300, 3), dtype=np.uint8)
    image[:] = [255, 100, 50]  # Blue=255, Green=100, Red=50 (BGR format)
    cv2.rectangle(image, (50, 50), (250, 250), (0, 255, 0), 2)
    cv2.putText(image, 'OpenCV Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)

print("Image processed successfully")
# Save the processed image (not the script) to a file
cv2.imwrite('processed_output.jpg', image)
print("Image saved as 'processed_output.jpg'")
