import numpy as np
import scipy.io
import random
import string

def calculate_mean(data):
    """
    Calculate the mean value of the input data
    Input: data - array of numeric values
    Output: result - mean value of the input data
    """
    if len(data) == 0:
        raise ValueError('Input data cannot be empty')
    
    return np.mean(data)

# Example usage
data = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

# Calculate mean using our function
mean_value = calculate_mean(data)

# Generate a random filename similar to MATLAB format
random_name = f"result_{random.randint(1000, 9999)}.mat"

# Save the mean value to the file using MATLAB-compatible format
scipy.io.savemat(random_name, {'mean_value': mean_value})

print(f'Mean value {mean_value:.4f} saved to file: {random_name}')