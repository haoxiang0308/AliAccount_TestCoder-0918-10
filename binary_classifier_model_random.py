"""
PyTorch Neural Network for Binary Classification

This module defines a simple neural network for binary classification tasks.
The model includes multiple hidden layers with dropout for regularization,
and uses sigmoid activation for the final binary output.
"""

import torch
import torch.nn as nn
import torch.nn.functional as F

class BinaryClassifier(nn.Module):
    """
    A neural network for binary classification.
    
    Architecture:
    - Input layer with configurable size
    - Hidden layer 1: 128 neurons with ReLU activation
    - Hidden layer 2: 64 neurons with ReLU activation
    - Hidden layer 3: 32 neurons with ReLU activation
    - Output layer: 1 neuron with sigmoid activation
    - Dropout layers for regularization
    """
    
    def __init__(self, input_size):
        """
        Initialize the model.
        
        Args:
            input_size (int): Number of input features
        """
        super(BinaryClassifier, self).__init__()
        
        # Define the layers
        self.fc1 = nn.Linear(input_size, 128)  # First hidden layer
        self.fc2 = nn.Linear(128, 64)          # Second hidden layer
        self.fc3 = nn.Linear(64, 32)           # Third hidden layer
        self.fc4 = nn.Linear(32, 1)            # Output layer (1 output for binary classification)
        self.dropout = nn.Dropout(0.2)         # Dropout for regularization
        
    def forward(self, x):
        """
        Forward pass through the network.
        
        Args:
            x (torch.Tensor): Input tensor of shape (batch_size, input_size)
            
        Returns:
            torch.Tensor: Output tensor of shape (batch_size, 1) with values between 0 and 1
        """
        x = F.relu(self.fc1(x))  # Apply ReLU activation to first layer
        x = self.dropout(x)
        x = F.relu(self.fc2(x))  # Apply ReLU activation to second layer
        x = self.dropout(x)
        x = F.relu(self.fc3(x))  # Apply ReLU activation to third layer
        x = self.dropout(x)
        x = torch.sigmoid(self.fc4(x))  # Sigmoid activation for binary classification
        return x

def create_model(input_size):
    """
    Factory function to create a binary classifier model.
    
    Args:
        input_size (int): Number of input features
        
    Returns:
        BinaryClassifier: Initialized model
    """
    return BinaryClassifier(input_size)

# Example usage (uncomment to run):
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