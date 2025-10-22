import random
import string
import os

def factorial(n):
    """
    Calculate the factorial of a number.
    
    Args:
        n (int): A non-negative integer
    
    Returns:
        int: The factorial of n
    
    Raises:
        ValueError: If n is negative
    """
    if n < 0:
        raise ValueError("Factorial is not defined for negative numbers")
    if n == 0 or n == 1:
        return 1
    result = 1
    for i in range(2, n + 1):
        result *= i
    return result

# Generate a random filename that starts with a letter (valid Python module name)
def generate_random_filename():
    """Generate a random Python filename that starts with a letter."""
    # Start with a random lowercase letter to ensure valid Python module name
    first_char = random.choice(string.ascii_lowercase)
    remaining_chars = ''.join(random.choices(string.ascii_lowercase + string.digits, k=9))
    random_name = first_char + remaining_chars
    return f"{random_name}.py"

# Save the factorial function to a randomly named Python file
random_filename = generate_random_filename()
with open(random_filename, 'w') as f:
    f.write('''def factorial(n):
    """
    Calculate the factorial of a number.
    
    Args:
        n (int): A non-negative integer
    
    Returns:
        int: The factorial of n
    
    Raises:
        ValueError: If n is negative
    """
    if n < 0:
        raise ValueError("Factorial is not defined for negative numbers")
    if n == 0 or n == 1:
        return 1
    result = 1
    for i in range(2, n + 1):
        result *= i
    return result
''')

print(f"Factorial function saved to: {random_filename}")

# Test the generated file
import importlib.util
spec = importlib.util.spec_from_file_location("factorial_module", random_filename)
module = importlib.util.module_from_spec(spec)
spec.loader.exec_module(module)

print(f"Testing the factorial function from {random_filename}:")
print(f"factorial(5) = {module.factorial(5)}")
print(f"factorial(0) = {module.factorial(0)}")
print(f"factorial(1) = {module.factorial(1)}")