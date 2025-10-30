# Filtered DataFrame saved to this file
# Generated on demand with filtered data

import pandas as pd

data = [{'Name': 'Bob', 'Age': 30, 'City': 'London', 'Salary': 60000}, {'Name': 'Charlie', 'Age': 35, 'City': 'Paris', 'Salary': 70000}, {'Name': 'Frank', 'Age': 45, 'City': 'Berlin', 'Salary': 80000}, {'Name': 'Grace', 'Age': 33, 'City': 'Madrid', 'Salary': 65000}, {'Name': 'Henry', 'Age': 29, 'City': 'Rome', 'Salary': 58000}]

# Reconstruct the DataFrame
filtered_df = pd.DataFrame(data)

print('Filtered DataFrame loaded:')
print(filtered_df)
