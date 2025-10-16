import numpy as np
import cv2

# Create a simple test image (a colored rectangle with some text)
width, height = 400, 300
img = np.zeros((height, width, 3), dtype=np.uint8)

# Draw a colored rectangle
img[50:250, 50:350] = [255, 100, 50]  # Orange rectangle

# Draw some shapes and text
cv2.rectangle(img, (100, 100), (300, 200), (0, 255, 0), 3)  # Green rectangle
cv2.circle(img, (200, 150), 50, (0, 0, 255), -1)  # Red circle
cv2.putText(img, 'Test Image', (120, 270), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)

# Save the image
cv2.imwrite('test_image.png', img)
print("Test image created: test_image.png")