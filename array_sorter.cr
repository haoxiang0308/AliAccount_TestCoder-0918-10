# Create an array with some elements
arr = [5, 2, 8, 1, 9, 3]

# Sort the array
sorted_arr = arr.sort

# Generate a random filename
random_filename = "sorted_array_#{rand(1000000)}.txt"

# Write the sorted array to the file
File.write(random_filename, sorted_arr.join(", "))

puts "Sorted array saved to #{random_filename}: #{sorted_arr}"