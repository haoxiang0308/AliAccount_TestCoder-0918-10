# Julia script for basic array operations

# Define a sample array
arr = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

println("Original array: ", arr)

# Calculate sum of the array
sum_result = sum(arr)
println("Sum of array elements: ", sum_result)

# Calculate mean of the array
mean_result = sum(arr) / length(arr)  # Manual calculation
println("Mean of array elements (manual): ", mean_result)

# Using built-in mean function
using Statistics
mean_builtin = mean(arr)
println("Mean of array elements (built-in): ", mean_builtin)

# Additional array operations
println("Maximum value: ", maximum(arr))
println("Minimum value: ", minimum(arr))
println("Length of array: ", length(arr))

# Working with a 2D array
matrix = [1 2 3; 4 5 6; 7 8 9]
println("2D Array (Matrix): ")
display(matrix)
println("Sum of 2D array: ", sum(matrix))
println("Mean of 2D array: ", mean(matrix))

# Demonstrating operations with floating point numbers
float_arr = [1.5, 2.7, 3.2, 4.8, 5.1]
println("Float array: ", float_arr)
println("Sum of float array: ", sum(float_arr))
println("Mean of float array: ", mean(float_arr))