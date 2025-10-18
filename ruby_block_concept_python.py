# Python equivalent of Ruby blocks for array iteration
# Demonstrating similar concepts to Ruby blocks using Python functions

# Define an array of sample elements
array = ['apple', 'banana', 'cherry', 'date', 'elderberry']

# Method 1: Using for loop (similar to Ruby's .each)
print("Using for loop (similar to Ruby's .each):")
for element in array:
    print(element)

print("\nUsing list comprehension for printing:")
[print(element) for element in array]  # This is similar to Ruby's block syntax

# Method 2: Using enumerate to get both index and element (similar to Ruby's .each_with_index)
print("\nUsing enumerate (similar to Ruby's .each_with_index):")
for index, element in enumerate(array):
    print(f"{index}: {element}")

# Method 3: Using a custom array to demonstrate more functional concepts
numbers = [1, 2, 3, 4, 5]

print("\nUsing for loop with numbers:")
for num in numbers:
    print(f"Number: {num}")

# Using map to transform elements (similar to Ruby's .map)
squared = list(map(lambda x: x * x, numbers))
print(f"\nSquared numbers: {squared}")

# Using list comprehension (Pythonic way similar to Ruby blocks)
squared_comprehension = [num * num for num in numbers]
print(f"Squared using list comprehension: {squared_comprehension}")

# Using filter to select elements (similar to Ruby's .select)
even_numbers = list(filter(lambda x: x % 2 == 0, numbers))
print(f"\nEven numbers: {even_numbers}")

# Using list comprehension for filtering (Pythonic way)
even_comprehension = [num for num in numbers if num % 2 == 0]
print(f"Even numbers using comprehension: {even_comprehension}")

# Demonstrating custom function that takes another function (similar to Ruby blocks)
def iterate_with_function(arr, func):
    """Apply a function to each element in the array"""
    for element in arr:
        func(element)

print("\nUsing custom function with lambda (similar to Ruby blocks):")
iterate_with_function(array, lambda x: print(f"Element: {x}"))

# Using functools.reduce for accumulation (similar to Ruby's .reduce)
from functools import reduce
sum_result = reduce(lambda x, y: x + y, numbers)
print(f"\nSum using reduce (similar to Ruby's .reduce): {sum_result}")