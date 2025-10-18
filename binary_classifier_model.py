import torch
import torch.nn as nn
import torch.nn.functional as F
import random
import string

class BinaryClassifier(nn.Module):
    """
    A simple neural network for binary classification using PyTorch
    """
    def __init__(self, input_size, hidden_size1=64, hidden_size2=32, dropout_rate=0.2):
        super(BinaryClassifier, self).__init__()
        
        # Define the layers
        self.fc1 = nn.Linear(input_size, hidden_size1)
        self.fc2 = nn.Linear(hidden_size1, hidden_size2)
        self.fc3 = nn.Linear(hidden_size2, 1)  # Output layer for binary classification
        
        # Batch normalization
        self.bn1 = nn.BatchNorm1d(hidden_size1)
        self.bn2 = nn.BatchNorm1d(hidden_size2)
        
        # Dropout for regularization
        self.dropout = nn.Dropout(dropout_rate)
        
        # Activation function
        self.relu = nn.ReLU()
        
    def forward(self, x):
        # First layer with batch norm and activation
        x = self.fc1(x)
        x = self.bn1(x)
        x = self.relu(x)
        x = self.dropout(x)
        
        # Second layer with batch norm and activation
        x = self.fc2(x)
        x = self.bn2(x)
        x = self.relu(x)
        x = self.dropout(x)
        
        # Output layer with sigmoid activation for binary classification
        x = self.fc3(x)
        x = torch.sigmoid(x)
        
        return x

def create_model(input_size, hidden_size1=64, hidden_size2=32, dropout_rate=0.2):
    """
    Function to create and return a binary classifier model
    """
    model = BinaryClassifier(input_size, hidden_size1, hidden_size2, dropout_rate)
    return model

# Example usage
if __name__ == "__main__":
    # Create a model for demonstration
    input_size = 10  # Example: 10 features
    model = BinaryClassifier(input_size)
    
    print("Model Architecture:")
    print(model)
    
    # Example of how to use the model
    sample_input = torch.randn(5, input_size)  # Batch of 5 samples with 10 features each
    output = model(sample_input)
    print(f"\nInput shape: {sample_input.shape}")
    print(f"Output shape: {output.shape}")
    print(f"Output (probabilities): {output.flatten()}")
    
    # Save the model
    torch.save(model.state_dict(), "binary_classifier.pth")
    print("\nModel saved as 'binary_classifier.pth'")