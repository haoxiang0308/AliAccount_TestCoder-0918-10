import random
import string

def factorial(n):
  """
  Calculates the factorial of a non-negative integer n.

  Args:
      n: The non-negative integer to calculate the factorial for.

  Returns:
      The factorial of n (n!), or None if n is negative.
  """
  if n < 0:
    print("Factorial is not defined for negative numbers.")
    return None
  elif n == 0 or n == 1:
    return 1
  else:
    result = 1
    for i in range(2, n + 1):
      result *= i
    return result

# Generate a random filename
random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'

# Write the function definition to the random file
with open(random_filename, 'w') as f:
  f.write('# This file contains the factorial function.\n')
  f.write('\n')
  import inspect
  f.write(inspect.getsource(factorial))

print(f"The factorial function has been saved to {random_filename}")

if __name__ == "__main__":
  # Example usage
  num = 5
  result = factorial(num)
  if result is not None:
    print(f"The factorial of {num} is {result}")