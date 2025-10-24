import tensorflow as tf
import numpy as np
import random
import string

# Generate random data for demonstration
def generate_sample_data():
    # Create sample data for linear regression: y = 2x + 1 + noise
    x = np.random.rand(100, 1).astype(np.float32)
    y = 2 * x + 1 + 0.1 * np.random.randn(100, 1).astype(np.float32)
    return x, y

# Build the linear regression model
def build_linear_model():
    model = tf.keras.Sequential([
        tf.keras.layers.Dense(1, input_shape=(1,), activation='linear')
    ])
    
    model.compile(
        optimizer='adam',
        loss='mean_squared_error',
        metrics=['mae']
    )
    
    return model

# Train the model
def train_model(model, x_train, y_train):
    history = model.fit(
        x_train, y_train,
        epochs=100,
        verbose=0,
        validation_split=0.2
    )
    return history

# Main execution
if __name__ == "__main__":
    # Generate sample data
    x_train, y_train = generate_sample_data()
    
    # Build the model
    model = build_linear_model()
    
    print("Model Architecture:")
    model.summary()
    
    # Train the model
    print("\nTraining the model...")
    history = train_model(model, x_train, y_train)
    
    # Evaluate the model
    loss, mae = model.evaluate(x_train, y_train, verbose=0)
    print(f"\nFinal loss: {loss:.4f}")
    print(f"Final MAE: {mae:.4f}")
    
    # Make a prediction with the trained model
    sample_input = np.array([[0.5]], dtype=np.float32)
    prediction = model.predict(sample_input, verbose=0)
    print(f"\nPrediction for input {sample_input[0][0]}: {prediction[0][0]:.4f}")
    print(f"Expected value (2*0.5 + 1): {2*0.5 + 1:.4f}")
    
    # Save the model
    model.save('linear_regression_trained_model.h5')
    print("\nModel saved as 'linear_regression_trained_model.h5'")