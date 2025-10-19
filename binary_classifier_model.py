import torch
import torch.nn as nn
import torch.nn.functional as F
import random
import string

class BinaryClassifier(nn.Module):
    """
    A simple neural network for binary classification.
    """
    def __init__(self, input_size, hidden_size=64):
        super(BinaryClassifier, self).__init__()
        # Input layer to hidden layer
        self.fc1 = nn.Linear(input_size, hidden_size)
        # Hidden layer to another hidden layer
        self.fc2 = nn.Linear(hidden_size, hidden_size // 2)
        # Hidden layer to output
        self.fc3 = nn.Linear(hidden_size // 2, 1)
        # Dropout for regularization
        self.dropout = nn.Dropout(0.2)
        
    def forward(self, x):
        # Apply ReLU activation function after each linear layer except the last
        x = F.relu(self.fc1(x))
        x = self.dropout(x)
        x = F.relu(self.fc2(x))
        x = self.dropout(x)
        # Use sigmoid for binary classification output
        x = torch.sigmoid(self.fc3(x))
        return x

def create_random_filename():
    """Generate a random filename with .py extension."""
    letters = string.ascii_lowercase
    random_string = ''.join(random.choice(letters) for i in range(10))
    return f"/workspace/{random_string}.py"

def save_model_to_random_file(input_size, hidden_size=64):
    """Create the model and save its definition to a randomly named file."""
    # Generate a random filename
    random_filename = create_random_filename()
    
    # Define the model as a string
    model_code = f'''import torch
import torch.nn as nn
import torch.nn.functional as F

class BinaryClassifier(nn.Module):
    """
    A neural network for binary classification.
    """
    def __init__(self, input_size, hidden_size={hidden_size}):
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
# model = BinaryClassifier(input_size={input_size})
# print(model)
'''
    
    # Write the model code to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(model_code)
    
    print(f"Binary classification model saved to: {random_filename}")
    return random_filename

if __name__ == "__main__":
    # Example: Create a model for 10-dimensional input data
    input_size = 10
    filename = save_model_to_random_file(input_size)
    
    # Example of how to use the model
    model = BinaryClassifier(input_size=input_size)
    
    # Example input tensor (batch size of 5, input size of 10)
    example_input = torch.randn(5, input_size)
    output = model(example_input)
    
    print(f"Model architecture:\\n{model}")
    print(f"Example input shape: {example_input.shape}")
    print(f"Example output shape: {output.shape}")
    print(f"Example output (probabilities): {output.flatten()}")