import pandas as pd
import random
import string
import os

# Create a sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'Diana', 'Eve', 'Frank', 'Grace', 'Henry'],
    'Age': [25, 30, 35, 28, 32, 27, 31, 29],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin', 'Rome', 'Madrid'],
    'Salary': [50000, 60000, 70000, 55000, 65000, 52000, 68000, 58000]
}

df = pd.DataFrame(data)

print("Original DataFrame:")
print(df)
print("\n" + "="*50 + "\n")

# Filter the DataFrame (e.g., people older than 29)
filtered_df = df[df['Age'] > 29]

print("Filtered DataFrame (Age > 29):")
print(filtered_df)
print("\n" + "="*50 + "\n")

# Generate a random filename for the .py file
def generate_random_filename():
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"filtered_data_{random_string}.py"

random_filename = generate_random_filename()

# Create content for the new .py file
file_content = f'''# Generated file: {random_filename}
# This file contains the filtered DataFrame

import pandas as pd

# Filtered DataFrame (Age > 29)
filtered_data = {filtered_df.to_dict()}

# Convert back to DataFrame
filtered_df = pd.DataFrame(filtered_data)

print("Filtered DataFrame loaded from {random_filename}:")
print(filtered_df)
'''

# Write the content to the randomly named .py file
with open(random_filename, 'w') as file:
    file.write(file_content)

print(f"Filtered DataFrame has been saved to '{random_filename}'")
print(f"File exists: {os.path.exists(random_filename)}")

# Verify the file was created and can be executed
print(f"\nFile content preview:")
with open(random_filename, 'r') as file:
    print(file.read()[:500] + "..." if len(file.read()) > 500 else file.read())