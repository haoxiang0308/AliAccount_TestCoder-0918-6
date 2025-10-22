# Filtered DataFrame saved to this file

import pandas as pd

filtered_data_dict = [{'Name': 'Bob', 'Age': 30, 'City': 'London', 'Salary': 60000}, {'Name': 'Charlie', 'Age': 35, 'City': 'Paris', 'Salary': 75000}, {'Name': 'Frank', 'Age': 45, 'City': 'Berlin', 'Salary': 80000}, {'Name': 'Grace', 'Age': 33, 'City': 'Rome', 'Salary': 65000}, {'Name': 'Henry', 'Age': 29, 'City': 'Madrid', 'Salary': 58000}]

# Convert back to DataFrame
filtered_data = pd.DataFrame(filtered_data_dict)

print('Filtered DataFrame:')
print(filtered_data)
