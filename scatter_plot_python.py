import matplotlib.pyplot as plt
import numpy as np
import random
import string

# Generate random data
np.random.seed(42)
x = np.random.randn(100)
y = 2 * x + np.random.randn(100) * 0.5  # y is related to x with some noise

# Generate a random filename
random_name = "scatter_plot_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + ".png"

# Create the scatter plot
plt.figure(figsize=(10, 7))
plt.scatter(x, y, alpha=0.7, color='blue')
plt.title('Scatter Plot of Random Data')
plt.xlabel('X Values')
plt.ylabel('Y Values')

# Add a regression line
z = np.polyfit(x, y, 1)
p = np.poly1d(z)
plt.plot(x, p(x), "r--", linewidth=2)

# Save the plot with the random filename
plt.savefig(random_name, dpi=300, bbox_inches='tight')
plt.close()

print(f"Scatter plot saved as: {random_name}")