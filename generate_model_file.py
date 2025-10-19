import random
import string
import os

def create_random_filename():
    """Generate a random filename with .py extension."""
    letters = string.ascii_lowercase
    random_string = ''.join(random.choice(letters) for i in range(10))
    return f"/workspace/{random_string}.py"

def create_binary_classifier_model_file():
    """Create a PyTorch neural network model for binary classification and save it to a randomly named file."""
    
    # Define the model code as a string
    model_code = '''import torch
import torch.nn as nn
import torch.nn.functional as F

class BinaryClassifier(nn.Module):
    """
    A neural network for binary classification.
    """
    def __init__(self, input_size, hidden_size=64):
        super(BinaryClassifier, self).__init__()
        self.fc1 = nn.Linear(input_size, hidden_size)
        self.fc2 = nn.Linear(hidden_size, hidden_size // 2)
        self.fc3 = nn.Linear(hidden_size // 2, 1)
        self.dropout = nn.Dropout(0.2)
        
    def forward(self, x):
        x = F.relu(self.fc1(x))
        x = self.dropout(x)
        x = F.relu(self.fc2(x))
        x = self.dropout(x)
        x = torch.sigmoid(self.fc3(x))
        return x

# Example usage:
if __name__ == "__main__":
    # Create a model for 10-dimensional input data
    input_size = 10
    model = BinaryClassifier(input_size=input_size)
    
    # Example input tensor (batch size of 5, input size of 10)
    example_input = torch.randn(5, input_size)
    output = model(example_input)
    
    print(f"Model architecture:\\n{model}")
    print(f"Example input shape: {example_input.shape}")
    print(f"Example output shape: {output.shape}")
    print(f"Example output (probabilities): {output.flatten()}")
'''
    
    # Generate a random filename
    random_filename = create_random_filename()
    
    # Write the model code to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(model_code)
    
    print(f"Binary classification model saved to: {random_filename}")
    return random_filename

if __name__ == "__main__":
    create_binary_classifier_model_file()