import torch
import torch.nn as nn
import torch.nn.functional as F
import random
import string

class BinaryClassifier(nn.Module):
    """
    A simple neural network for binary classification.
    """
    def __init__(self, input_size, hidden_size1=64, hidden_size2=32, dropout_rate=0.2):
        super(BinaryClassifier, self).__init__()
        
        # Define the layers
        self.fc1 = nn.Linear(input_size, hidden_size1)  # First hidden layer
        self.fc2 = nn.Linear(hidden_size1, hidden_size2)  # Second hidden layer
        self.fc3 = nn.Linear(hidden_size2, 1)  # Output layer (1 output for binary classification)
        
        # Dropout for regularization
        self.dropout = nn.Dropout(dropout_rate)
        
        # Batch normalization
        self.bn1 = nn.BatchNorm1d(hidden_size1)
        self.bn2 = nn.BatchNorm1d(hidden_size2)
    
    def forward(self, x):
        # First hidden layer with ReLU activation and batch norm
        x = F.relu(self.bn1(self.fc1(x)))
        x = self.dropout(x)
        
        # Second hidden layer with ReLU activation and batch norm
        x = F.relu(self.bn2(self.fc2(x)))
        x = self.dropout(x)
        
        # Output layer with sigmoid activation for binary classification
        x = torch.sigmoid(self.fc3(x))
        
        return x

def create_random_filename():
    """Generate a random filename for the model script."""
    letters = string.ascii_lowercase + string.digits
    random_string = ''.join(random.choice(letters) for i in range(10))
    return f"binary_classifier_{random_string}.py"

def save_model_to_random_file(input_size, hidden_size1=64, hidden_size2=32, dropout_rate=0.2):
    """Create and save the model to a randomly named file."""
    # Create the model
    model = BinaryClassifier(input_size, hidden_size1, hidden_size2, dropout_rate)
    
    # Generate random filename
    filename = create_random_filename()
    
    # Write the model code to the file
    with open(filename, 'w') as f:
        f.write(f'''import torch
import torch.nn as nn
import torch.nn.functional as F

class BinaryClassifier(nn.Module):
    """
    A neural network for binary classification.
    Input size: {input_size}
    Hidden layers: {hidden_size1} -> {hidden_size2}
    Dropout rate: {dropout_rate}
    """
    def __init__(self, input_size, hidden_size1={hidden_size1}, hidden_size2={hidden_size2}, dropout_rate={dropout_rate}):
        super(BinaryClassifier, self).__init__()
        
        # Define the layers
        self.fc1 = nn.Linear(input_size, hidden_size1)
        self.fc2 = nn.Linear(hidden_size1, hidden_size2)
        self.fc3 = nn.Linear(hidden_size2, 1)
        
        # Dropout for regularization
        self.dropout = nn.Dropout(dropout_rate)
        
        # Batch normalization
        self.bn1 = nn.BatchNorm1d(hidden_size1)
        self.bn2 = nn.BatchNorm1d(hidden_size2)
    
    def forward(self, x):
        # First hidden layer with ReLU activation and batch norm
        x = F.relu(self.bn1(self.fc1(x)))
        x = self.dropout(x)
        
        # Second hidden layer with ReLU activation and batch norm
        x = F.relu(self.bn2(self.fc2(x)))
        x = self.dropout(x)
        
        # Output layer with sigmoid activation for binary classification
        x = torch.sigmoid(self.fc3(x))
        
        return x

# Example usage:
if __name__ == "__main__":
    # Create model instance
    model = BinaryClassifier(input_size={input_size})
    
    # Example input tensor (batch_size=32, input_size={input_size})
    example_input = torch.randn(32, {input_size})
    
    # Forward pass
    output = model(example_input)
    
    print(f"Model input shape: {{example_input.shape}}")
    print(f"Model output shape: {{output.shape}}")
    print("Output (first 5 values):", output[:5].flatten().tolist())
''')
    
    print(f"Binary classification model saved to: {filename}")
    return filename

# Create and save the model to a randomly named file
if __name__ == "__main__":
    # Example: Create a model for input size of 10
    random_filename = save_model_to_random_file(input_size=10)
    print(f"Model successfully created and saved as: {random_filename}")