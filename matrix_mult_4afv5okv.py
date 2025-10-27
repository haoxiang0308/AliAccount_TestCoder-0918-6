#!/usr/bin/env python3
"""
NumPy Matrix Multiplication Script
This script demonstrates matrix multiplication using NumPy.
"""

import numpy as np

def main():
    print("NumPy Matrix Multiplication Example")
    print("=" * 40)
    
    # Create two random matrices
    matrix_a = np.array([[1, 2, 3],
                         [4, 5, 6]])
    
    matrix_b = np.array([[7, 8],
                         [9, 10],
                         [11, 12]])
    
    print("Matrix A:")
    print(matrix_a)
    print("\nMatrix B:")
    print(matrix_b)
    
    # Perform matrix multiplication using np.dot() or @ operator
    result = np.dot(matrix_a, matrix_b)
    # Alternative: result = matrix_a @ matrix_b
    
    print("\nResult of A × B:")
    print(result)
    
    # Verify dimensions
    print(f"\nDimensions: A{matrix_a.shape} × B{matrix_b.shape} = Result{result.shape}")
    
    # Create random matrices of different sizes for another example
    print("\n" + "=" * 40)
    print("Random Matrix Multiplication Example")
    
    # Random 3x3 matrix
    rand_matrix1 = np.random.rand(3, 3) * 10  # Scale up for better visibility
    rand_matrix2 = np.random.rand(3, 3) * 10  # Scale up for better visibility
    
    print("Random Matrix 1:")
    print(rand_matrix1)
    print("\nRandom Matrix 2:")
    print(rand_matrix2)
    
    result_rand = np.dot(rand_matrix1, rand_matrix2)
    
    print("\nResult of Random Matrix Multiplication:")
    print(result_rand)
    
    # Show that matrix multiplication is not commutative
    print("\nMatrix multiplication is not commutative:")
    result12 = np.dot(rand_matrix1, rand_matrix2)
    result21 = np.dot(rand_matrix2, rand_matrix1)
    
    print("M1 × M2 ≠ M2 × M1 (usually):")
    print("M1 × M2:")
    print(result12)
    print("M2 × M1:")
    print(result21)
    print("Are they equal?", np.allclose(result12, result21))

if __name__ == "__main__":
    main()