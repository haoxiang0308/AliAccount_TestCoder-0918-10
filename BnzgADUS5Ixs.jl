# Julia script for basic array operations
using Statistics

# Define a sample array
arr = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

println("Original array: ", arr)

# Calculate the sum
array_sum = sum(arr)
println("Sum of array elements: ", array_sum)

# Calculate the mean
array_mean = mean(arr)
println("Mean of array elements: ", array_mean)

# Additional operations
array_length = length(arr)
println("Length of array: ", array_length)

array_max = maximum(arr)
println("Maximum value: ", array_max)

array_min = minimum(arr)
println("Minimum value: ", array_min)

# Calculate the product
array_product = prod(arr)
println("Product of array elements: ", array_product)

# Calculate the standard deviation
array_std = std(arr)
println("Standard deviation: ", array_std)

# Calculate the variance
array_var = var(arr)
println("Variance: ", array_var)

# Create a 2D array and perform operations
matrix = [1 2 3; 4 5 6; 7 8 9]
println("\n2D Array (Matrix):")
println(matrix)

# Sum of all elements in 2D array
matrix_sum = sum(matrix)
println("Sum of all elements in matrix: ", matrix_sum)

# Mean of all elements in 2D array
matrix_mean = mean(matrix)
println("Mean of all elements in matrix: ", matrix_mean)

# Sum along each column
column_sums = sum(matrix, dims=1)
println("Sum along each column: ", column_sums)

# Sum along each row
row_sums = sum(matrix, dims=2)
println("Sum along each row: ", row_sums)