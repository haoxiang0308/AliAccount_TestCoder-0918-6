# Script to generate a random .jl filename and save matrix transpose code to it

using Random
using Printf

# Function to generate a random string of specified length
function generate_random_string(length::Int)
    chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    return join([chars[rand(1:end)] for _ in 1:length])
end

# Generate a random filename with .jl extension
random_filename = generate_random_string(10) * ".jl"

# Matrix transpose code to save
matrix_transpose_code = raw"""
# Julia script to create a matrix and perform transpose operation

# Create a sample matrix
matrix = [1 2 3; 4 5 6; 7 8 9]

println("Original Matrix:")
display(matrix)

# Perform transpose operation
transposed_matrix = transpose(matrix)

println("\nTransposed Matrix:")
display(transposed_matrix)

# Alternative syntax for transpose
transposed_matrix_alt = matrix'

println("\nTransposed Matrix (using ' operator):")
display(transposed_matrix_alt)

# Create another example with a non-square matrix
matrix2 = [1 2 3 4; 5 6 7 8]

println("\nSecond Matrix (non-square):")
display(matrix2)

println("\nTransposed Second Matrix:")
display(transpose(matrix2))
"""

# Write the code to the randomly named file
open(random_filename, "w") do file
    write(file, matrix_transpose_code)
end

println("Matrix transpose code saved to: ", random_filename)