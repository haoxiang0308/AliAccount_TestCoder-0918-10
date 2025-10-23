# Filtered DataFrame saved to this file

import pandas as pd

# Data for the filtered DataFrame
filtered_data = [{'Name': 'Bob', 'Age': 30, 'City': 'London', 'Salary': 60000}, {'Name': 'Charlie', 'Age': 35, 'City': 'Paris', 'Salary': 70000}, {'Name': 'David', 'Age': 28, 'City': 'Tokyo', 'Salary': 55000}, {'Name': 'Frank', 'Age': 33, 'City': 'Berlin', 'Salary': 65000}]

# Create DataFrame from the saved data
df_filtered = pd.DataFrame(filtered_data)

print('Filtered DataFrame:')
print(df_filtered)
