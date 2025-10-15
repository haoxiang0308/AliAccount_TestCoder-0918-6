# Julia script for basic array operations
# This script demonstrates sum and mean operations on arrays

# Define a sample array
arr = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

println("Original array: ", arr)

# Calculate the sum of the array
array_sum = sum(arr)
println("Sum of array elements: ", array_sum)

# Calculate the mean of the array
array_mean = mean(arr)
println("Mean of array elements: ", array_mean)

# Additional operations
println("Length of array: ", length(arr))
println("Maximum value: ", maximum(arr))
println("Minimum value: ", minimum(arr))

# Create another array with random values
using Random
random_arr = rand(1:100, 10)  # 10 random integers between 1 and 100
println("Random array: ", random_arr)
println("Sum of random array: ", sum(random_arr))
println("Mean of random array: ", mean(random_arr))

# Define a function to calculate sum
function calculate_sum(input_array)
    total = 0
    for element in input_array
        total += element
    end
    return total
end

# Define a function to calculate mean
function calculate_mean(input_array)
    return calculate_sum(input_array) / length(input_array)
end

# Test custom functions
println("\nUsing custom functions:")
println("Custom sum: ", calculate_sum(arr))
println("Custom mean: ", calculate_mean(arr))