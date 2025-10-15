import numpy as np

# Create two random matrices
A = np.random.rand(3, 4)
B = np.random.rand(4, 2)

print("Matrix A:")
print(A)
print()
print("Matrix B:")
print(B)
print()

# Perform matrix multiplication
result = np.dot(A, B)
# Alternative: result = A @ B

print("Result of A * B:")
print(result)
print()

# Verify dimensions
print(f"A shape: {A.shape}")
print(f"B shape: {B.shape}")
print(f"Result shape: {result.shape}")
