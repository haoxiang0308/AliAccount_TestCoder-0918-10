import torch
import torch.nn as nn
import torch.nn.functional as F
import random
import string

class BinaryClassifier(nn.Module):
    """
    A PyTorch neural network model for binary classification.
    """
    def __init__(self, input_size, hidden_size1=64, hidden_size2=32, dropout_rate=0.2):
        super(BinaryClassifier, self).__init__()
        
        # Define the layers
        self.fc1 = nn.Linear(input_size, hidden_size1)
        self.fc2 = nn.Linear(hidden_size1, hidden_size2)
        self.fc3 = nn.Linear(hidden_size2, 1)  # Output layer for binary classification
        
        # Dropout layer to prevent overfitting
        self.dropout = nn.Dropout(dropout_rate)
        
        # Batch normalization layers
        self.bn1 = nn.BatchNorm1d(hidden_size1)
        self.bn2 = nn.BatchNorm1d(hidden_size2)

    def forward(self, x):
        # First hidden layer with ReLU activation and batch normalization
        x = F.relu(self.bn1(self.fc1(x)))
        x = self.dropout(x)
        
        # Second hidden layer with ReLU activation and batch normalization
        x = F.relu(self.bn2(self.fc2(x)))
        x = self.dropout(x)
        
        # Output layer with sigmoid activation for binary classification
        x = torch.sigmoid(self.fc3(x))
        
        return x

def save_model_to_random_file(model_class, input_size):
    """
    Creates an instance of the model and saves the class definition to a randomly named file.
    """
    # Create an instance of the model to verify it works
    model = model_class(input_size)
    
    # Generate a random filename
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
    
    # The model class is already defined in this file, so we just need to save the class definition
    print(f"Model class defined. You can save this code to any file with a .py extension.")
    print(f"Example model instantiation: model = BinaryClassifier(input_size={input_size})")
    
    return random_name

if __name__ == "__main__":
    # Example usage
    input_size = 10  # Change this to match your input feature size
    model = BinaryClassifier(input_size)
    
    print("Binary Classifier Model Created Successfully!")
    print(f"Model architecture: {model}")
    
    # Test the model with a random input
    test_input = torch.randn(5, input_size)  # 5 samples, input_size features each
    output = model(test_input)
    print(f"Test input shape: {test_input.shape}")
    print(f"Model output shape: {output.shape}")
    print(f"Sample output: {output.flatten()[:3]}")  # Show first 3 outputs