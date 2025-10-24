import torch
import torch.nn as nn
import torch.nn.functional as F

class BinaryClassifier(nn.Module):
    """
    A neural network for binary classification.
    This model takes an input tensor and outputs a single value between 0 and 1,
    representing the probability of belonging to the positive class.
    """
    def __init__(self, input_size, hidden_size1=128, hidden_size2=64, hidden_size3=32, dropout_rate=0.3):
        """
        Initialize the binary classifier model.
        
        Args:
            input_size (int): Number of input features
            hidden_size1 (int): Size of first hidden layer
            hidden_size2 (int): Size of second hidden layer
            hidden_size3 (int): Size of third hidden layer
            dropout_rate (float): Dropout rate for regularization
        """
        super(BinaryClassifier, self).__init__()
        
        # Define the layers
        self.fc1 = nn.Linear(input_size, hidden_size1)  # First hidden layer
        self.fc2 = nn.Linear(hidden_size1, hidden_size2)  # Second hidden layer
        self.fc3 = nn.Linear(hidden_size2, hidden_size3)  # Third hidden layer
        self.fc4 = nn.Linear(hidden_size3, 1)  # Output layer (1 output for binary classification)
        
        # Batch normalization layers
        self.bn1 = nn.BatchNorm1d(hidden_size1)
        self.bn2 = nn.BatchNorm1d(hidden_size2)
        self.bn3 = nn.BatchNorm1d(hidden_size3)
        
        # Dropout for regularization
        self.dropout = nn.Dropout(dropout_rate)
        
        # Activation function
        self.relu = nn.ReLU()

    def forward(self, x):
        """
        Forward pass through the network.
        
        Args:
            x (torch.Tensor): Input tensor of shape (batch_size, input_size)
            
        Returns:
            torch.Tensor: Output tensor of shape (batch_size, 1) with values between 0 and 1
        """
        # First hidden layer with ReLU activation and batch normalization
        x = self.relu(self.bn1(self.fc1(x)))
        x = self.dropout(x)
        
        # Second hidden layer with ReLU activation and batch normalization
        x = self.relu(self.bn2(self.fc2(x)))
        x = self.dropout(x)
        
        # Third hidden layer with ReLU activation and batch normalization
        x = self.relu(self.bn3(self.fc3(x)))
        x = self.dropout(x)
        
        # Output layer with sigmoid activation for binary classification
        x = torch.sigmoid(self.fc4(x))
        
        return x

def create_model(input_size, hidden_size1=128, hidden_size2=64, hidden_size3=32, dropout_rate=0.3):
    """
    Factory function to create a binary classifier model.
    
    Args:
        input_size (int): Number of input features
        hidden_size1 (int): Size of first hidden layer
        hidden_size2 (int): Size of second hidden layer
        hidden_size3 (int): Size of third hidden layer
        dropout_rate (float): Dropout rate for regularization
    
    Returns:
        BinaryClassifier: The initialized model
    """
    model = BinaryClassifier(
        input_size=input_size,
        hidden_size1=hidden_size1,
        hidden_size2=hidden_size2,
        hidden_size3=hidden_size3,
        dropout_rate=dropout_rate
    )
    return model

# Example usage
if __name__ == "__main__":
    # Create a model for a dataset with 20 input features
    model = create_model(input_size=20)
    
    # Print the model architecture
    print("Model Architecture:")
    print(model)
    
    # Create a sample input tensor (5 samples, 20 features each)
    sample_input = torch.randn(5, 20)
    
    # Forward pass
    output = model(sample_input)
    
    print(f"\nInput shape: {sample_input.shape}")
    print(f"Output shape: {output.shape}")
    print(f"Output values: {output.flatten()}")
    
    # Show that outputs are probabilities (between 0 and 1)
    print(f"All outputs between 0 and 1: {all(0 <= val <= 1 for val in output.flatten())}")