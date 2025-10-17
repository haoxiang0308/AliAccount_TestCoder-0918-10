import tensorflow as tf
import numpy as np
import matplotlib.pyplot as plt

# Generate sample data
np.random.seed(42)
X = np.random.randn(100, 1).astype(np.float32)
y = 2 * X + 1 + 0.1 * np.random.randn(100, 1).astype(np.float32)

# Build the model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(units=1, input_shape=(1,))
])

# Compile the model
model.compile(optimizer='sgd', loss='mean_squared_error', metrics=['mae'])

# Train the model
print("Training the model...")
history = model.fit(X, y, epochs=100, verbose=0)

# Evaluate the model
loss, mae = model.evaluate(X, y, verbose=0)
print(f"Final loss: {loss:.4f}, Final MAE: {mae:.4f}")

# Make a prediction
sample_prediction = model.predict(X[:5])
print(f"Sample predictions: {sample_prediction.flatten()}")
print(f"Actual values: {y[:5].flatten()}")

# Print model weights
weights, bias = model.layers[0].get_weights()
print(f"Learned weight: {weights[0][0]:.4f}, Learned bias: {bias[0]:.4f}")

print("Model summary:")
model.summary()