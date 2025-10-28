import tensorflow as tf
import numpy as np
import random
import string

# Generate random filename
def generate_random_filename():
    chars = string.ascii_lowercase + string.ascii_uppercase + string.digits
    filename = ''.join(random.choice(chars) for _ in range(10)) + '.py'
    return filename

# Generate random data for linear regression
X = np.random.randn(100, 1).astype(np.float32)
y = 2 * X + 1 + 0.1 * np.random.randn(100, 1).astype(np.float32)  # y = 2x + 1 + noise

# Create the model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,))
])

# Compile the model
model.compile(optimizer='sgd',  # Using simpler optimizer
              loss='mean_squared_error',
              metrics=['mae'])

# Train the model for fewer epochs
print("Training the model...")
history = model.fit(X, y, epochs=10, verbose=1)  # Reduced epochs

# Print final loss
print(f"Final loss: {history.history['loss'][-1]:.4f}")

# Create the TensorFlow script content
script_content = '''import tensorflow as tf
import numpy as np

# Generate random data for linear regression
X = np.random.randn(50, 1).astype(np.float32)  # Smaller dataset
y = 2 * X + 1 + 0.1 * np.random.randn(50, 1).astype(np.float32)  # y = 2x + 1 + noise

# Create the model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,))
])

# Compile the model
model.compile(optimizer='sgd',
              loss='mean_squared_error',
              metrics=['mae'])

# Train the model
print("Training the model...")
history = model.fit(X, y, epochs=5, verbose=1)  # Fewer epochs

# Print final loss
print(f"Final loss: {history.history['loss'][-1]:.4f}")

# Make a prediction
sample_input = np.array([[1.0]], dtype=np.float32)
prediction = model.predict(sample_input)
print(f"Prediction for input {sample_input[0][0]}: {prediction[0][0]:.4f}")
'''

# Generate a random filename
random_filename = generate_random_filename()

# Save the script with the random filename
with open(random_filename, 'w') as f:
    f.write(script_content)

print(f"TensorFlow script saved as: {random_filename}")
print("\nScript content:")
print(script_content)