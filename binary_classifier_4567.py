import torch
import torch.nn as nn
import torch.nn.functional as F
import random
import string

class BinaryClassifier(nn.Module):
    """
    A simple neural network for binary classification.
    This model consists of an input layer, two hidden layers, and an output layer.
    """
    def __init__(self, input_size):
        super(BinaryClassifier, self).__init__()
        # Define the layers
        self.fc1 = nn.Linear(input_size, 128)  # First hidden layer
        self.fc2 = nn.Linear(128, 64)          # Second hidden layer
        self.fc3 = nn.Linear(64, 32)           # Third hidden layer
        self.fc4 = nn.Linear(32, 1)            # Output layer (1 output for binary classification)
        self.dropout = nn.Dropout(0.2)         # Dropout for regularization
        
    def forward(self, x):
        # Forward pass through the network
        x = F.relu(self.fc1(x))  # Apply ReLU activation to first layer
        x = self.dropout(x)
        x = F.relu(self.fc2(x))  # Apply ReLU activation to second layer
        x = self.dropout(x)
        x = F.relu(self.fc3(x))  # Apply ReLU activation to third layer
        x = self.dropout(x)
        x = torch.sigmoid(self.fc4(x))  # Sigmoid activation for binary classification
        return x

# Example usage:
if __name__ == "__main__":
    # Create a model instance with input size of 10 features
    model = BinaryClassifier(input_size=10)
    
    # Print the model architecture
    print("Model Architecture:")
    print(model)
    
    # Create a sample input tensor (batch_size=5, input_size=10)
    sample_input = torch.randn(5, 10)
    
    # Get model predictions
    predictions = model(sample_input)
    print(f"\nInput shape: {sample_input.shape}")
    print(f"Output shape: {predictions.shape}")
    print(f"Sample predictions: {predictions.flatten()}")
    
    # Save the model
    model_save_path = "binary_classifier_model.pth"
    torch.save(model.state_dict(), model_save_path)
    print(f"\nModel saved to {model_save_path}")