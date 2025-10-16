# Filtered DataFrame saved to this file
import pandas as pd

data = {'Name': ['Bob', 'Charlie', 'Frank', 'Grace', 'Henry'], 'Age': [30, 35, 45, 33, 29], 'City': ['London', 'Paris', 'Berlin', 'Madrid', 'Rome'], 'Salary': [60000, 70000, 80000, 65000, 58000]}
filtered_df = pd.DataFrame(data)

print('Filtered DataFrame:')
print(filtered_df)
