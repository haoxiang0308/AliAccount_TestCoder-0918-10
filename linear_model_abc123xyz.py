import sys
try:
    import tensorflow as tf
    TF_AVAILABLE = True
except ImportError:
    TF_AVAILABLE = False
    print("TensorFlow is not available in this environment.")
    print("Install it using: pip install tensorflow")

if TF_AVAILABLE:
    import numpy as np
    import random
    import string

    # Generate random data for linear regression
    def generate_data(num_samples=100):
        X = np.random.randn(num_samples, 1).astype(np.float32)
        y = 2 * X + 1 + 0.1 * np.random.randn(num_samples, 1).astype(np.float32)  # y = 2x + 1 + noise
        return X, y

    # Build the linear regression model
    def build_linear_model():
        model = tf.keras.Sequential([
            tf.keras.layers.Dense(1, input_shape=(1,))
        ])
        model.compile(optimizer='adam', loss='mean_squared_error', metrics=['mae'])
        return model

    # Generate training data
    X_train, y_train = generate_data(1000)

    # Build the model
    model = build_linear_model()

    # Train the model
    print("Training the model...")
    history = model.fit(X_train, y_train, epochs=50, verbose=0)

    # Print final loss
    print(f"Final loss: {history.history['loss'][-1]:.4f}")

    # Show some predictions
    print("\nSample predictions:")
    for i in range(3):
        x_sample = X_train[i:i+1]
        pred = model.predict(x_sample, verbose=0)
        print(f"Input: {x_sample[0][0]:.2f}, Predicted: {pred[0][0]:.2f}, Actual: {y_train[i][0]:.2f}")

    # Save the model
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.h5'
    model.save(random_name)
    print(f"\nModel saved as {random_name}")
else:
    print("TensorFlow is required to run this script.")
    print("Please install it using: pip install tensorflow")