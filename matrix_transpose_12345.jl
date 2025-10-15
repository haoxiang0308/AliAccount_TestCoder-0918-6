# Julia script to create a matrix and perform transpose operation

# Create a sample matrix
matrix = [1 2 3; 4 5 6; 7 8 9]

println("Original matrix:")
display(matrix)

# Transpose the matrix
transposed_matrix = transpose(matrix)

println("\nTransposed matrix:")
display(transposed_matrix)

# Another example with a non-square matrix
matrix2 = [1 2 3 4; 5 6 7 8]

println("\nSecond original matrix:")
display(matrix2)

transposed_matrix2 = transpose(matrix2)

println("\nSecond transposed matrix:")
display(transposed_matrix2)