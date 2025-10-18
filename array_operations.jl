#!/usr/bin/env julia

# Define a function to calculate sum of an array
function calculate_sum(arr)
    return sum(arr)
end

# Define a function to calculate mean of an array
function calculate_mean(arr)
    return sum(arr) / length(arr)
end

# Example array
my_array = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

println("Original array: ", my_array)

# Calculate sum
array_sum = calculate_sum(my_array)
println("Sum of array elements: ", array_sum)

# Calculate mean
array_mean = calculate_mean(my_array)
println("Mean of array elements: ", array_mean)

# Additional array operations
println("Maximum value: ", maximum(my_array))
println("Minimum value: ", minimum(my_array))
println("Length of array: ", length(my_array))

# Test with another array
another_array = [2.5, 4.7, 1.3, 8.9, 5.1]
println("\nAnother array: ", another_array)
println("Sum: ", calculate_sum(another_array))
println("Mean: ", calculate_mean(another_array))