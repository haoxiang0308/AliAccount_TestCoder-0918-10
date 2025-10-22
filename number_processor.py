import random
import string
import os

def process_numbers(numbers):
    """Process a list of numbers by squaring each number and filtering even squares."""
    return [x * x for x in numbers if (x * x) % 2 == 0]

def generate_random_filename():
    """Generate a random filename."""
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"/workspace/processed_numbers_{random_string}.txt"

# Main execution
numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
processed_numbers = process_numbers(numbers)

filename = generate_random_filename()
content = f"Original numbers: {numbers}\nProcessed numbers: {processed_numbers}"

with open(filename, 'w') as f:
    f.write(content)

print(f"Processed numbers: {processed_numbers}")
print(f"Results saved to: {filename}")