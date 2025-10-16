# Matrix creation and transpose example

# Create a matrix
matrix = [1 2 3; 4 5 6; 7 8 9]
println("Original Matrix:")
display(matrix)
println()

# Perform transpose operation
transposed_matrix = transpose(matrix)
println("Transposed Matrix:")
display(transposed_matrix)
println()

# Generate a random filename
using Random
random_filename = "matrix_transpose_" * string(randstring(8)) * ".jl"

# Create the Julia code as a string
julia_code = """# Matrix creation and transpose example

# Create a matrix
matrix = [1 2 3; 4 5 6; 7 8 9]
println("Original Matrix:")
display(matrix)
println()

# Perform transpose operation
transposed_matrix = transpose(matrix)
println("Transposed Matrix:")
display(transposed_matrix)
println()
"""

# Write the code to the random filename
write(random_filename, julia_code)
println("Julia script saved to: ", random_filename)