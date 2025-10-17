import tensorflow as tf
import numpy as np
import random
import os

# Set random seed for reproducibility
random.seed(42)
np.random.seed(42)
tf.random.set_seed(42)

def create_linear_regression_model():
    """
    Creates a simple linear regression model using TensorFlow
    """
    # Generate sample data for linear regression: y = 2x + 1 + noise
    num_samples = 1000
    X = np.random.randn(num_samples, 1).astype(np.float32)
    y = 2 * X + 1 + 0.1 * np.random.randn(num_samples, 1).astype(np.float32)
    
    # Create a simple model: single dense layer (linear: y = wx + b)
    model = tf.keras.Sequential([
        tf.keras.layers.Dense(units=1, input_shape=(1,))
    ])
    
    # Compile the model with optimizer, loss function, and metrics
    model.compile(
        optimizer='adam',
        loss='mean_squared_error',
        metrics=['mae']
    )
    
    # Print model summary
    print("Model Summary:")
    model.summary()
    
    # Train the model
    print("\nTraining the model...")
    history = model.fit(X, y, epochs=50, verbose=0, validation_split=0.2)
    
    # Print final loss
    print(f"Final training loss: {history.history['loss'][-1]:.4f}")
    print(f"Final validation loss: {history.history['val_loss'][-1]:.4f}")
    
    # Test the model with a sample prediction
    test_x = np.array([[1.0], [2.0], [3.0]], dtype=np.float32)
    predictions = model.predict(test_x)
    print(f"\nTest predictions for inputs {test_x.flatten()}: {predictions.flatten()}")
    
    return model

if __name__ == "__main__":
    print("Building a simple linear regression model with TensorFlow...")
    model = create_linear_regression_model()
    
    # Save the model
    model.save('linear_regression_trained_model.h5')
    print("\nModel saved as 'linear_regression_trained_model.h5'")