# Julia script for basic array operations

# Function to calculate sum of an array
function calculate_sum(arr)
    return sum(arr)
end

# Function to calculate mean of an array
function calculate_mean(arr)
    return sum(arr) / length(arr)
end

# Example array
numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

# Perform operations
array_sum = calculate_sum(numbers)
array_mean = calculate_mean(numbers)

println("Array: ", numbers)
println("Sum: ", array_sum)
println("Mean: ", array_mean)

# Additional examples with different arrays
println("\n--- Additional Examples ---")

# Array of floating point numbers
float_numbers = [1.5, 2.7, 3.2, 4.8, 5.1]
println("Float Array: ", float_numbers)
println("Sum: ", calculate_sum(float_numbers))
println("Mean: ", calculate_mean(float_numbers))

# Array of negative numbers
negative_numbers = [-5, -3, -1, -7, -2]
println("\nNegative Array: ", negative_numbers)
println("Sum: ", calculate_sum(negative_numbers))
println("Mean: ", calculate_mean(negative_numbers))