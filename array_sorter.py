import random
import string

# Create an array with some elements
arr = [5, 2, 8, 1, 9, 3]

# Sort the array
sorted_arr = sorted(arr)

# Generate a random filename
random_filename = "sorted_array_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + ".txt"

# Write the sorted array to the file
with open(random_filename, 'w') as f:
    f.write(", ".join(map(str, sorted_arr)))

print(f"Sorted array saved to {random_filename}: {sorted_arr}")