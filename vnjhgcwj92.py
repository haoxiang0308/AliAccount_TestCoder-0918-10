# Filtered DataFrame saved to this file

import pandas as pd

data_dict = {
    'Name': ['Alice', 'David', 'Eva', 'Henry'],
    'Age': [25, 28, 22, 27],
    'City': ['New York', 'Tokyo', 'Sydney', 'Rome'],
    'Salary': [50000, 55000, 45000, 58000],
}

filtered_df = pd.DataFrame(data_dict)
print('Filtered DataFrame:')
print(filtered_df)
