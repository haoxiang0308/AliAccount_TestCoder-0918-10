import matplotlib.pyplot as plt
import numpy as np
import random
import string
import os

# Generate random filename with .png extension
def generate_random_filename():
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_name}.png"

# Create x values
x = np.linspace(0, 10, 100)

# Create multiple y datasets
y1 = np.sin(x)
y2 = np.cos(x)
y3 = np.tan(x/2)
y4 = x * 0.5

# Create the plot with multiple lines
plt.figure(figsize=(10, 6))
plt.plot(x, y1, label='sin(x)', linewidth=2)
plt.plot(x, y2, label='cos(x)', linewidth=2)
plt.plot(x, y3, label='tan(x/2)', linewidth=2)
plt.plot(x, y4, label='0.5x', linewidth=2)

# Add labels and title
plt.xlabel('X values')
plt.ylabel('Y values')
plt.title('Multiple Lines Plot')
plt.legend()
plt.grid(True, alpha=0.3)

# Generate random filename and save the plot
random_filename = generate_random_filename()
plt.savefig(random_filename)
print(f"Plot saved as: {random_filename}")
plt.show()