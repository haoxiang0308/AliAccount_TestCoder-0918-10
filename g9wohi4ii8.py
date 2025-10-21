import pandas as pd

# This script was randomly generated
# Filtered DataFrame with Age > 25 and Salary > 55000

data = {
    'Name': ['Bob', 'David', 'Frank', 'Grace', 'Henry'],
    'Age': [32, 47, 38, 31, 29],
    'City': ['London', 'Tokyo', 'London', 'Paris', 'Berlin'],
    'Salary': [60000, 80000, 70000, 58000, 65000]
}

filtered_df = pd.DataFrame(data)
print("Filtered DataFrame:")
print(filtered_df)
