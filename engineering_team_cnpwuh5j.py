# Filtered DataFrame saved to this file
import pandas as pd

data = [{'Name': 'Bob', 'Age': 30, 'City': 'London', 'Salary': 60000, 'Department': 'Engineering'}, {'Name': 'Charlie', 'Age': 35, 'City': 'Paris', 'Salary': 70000, 'Department': 'Engineering'}, {'Name': 'Henry', 'Age': 34, 'City': 'Rome', 'Salary': 68000, 'Department': 'Engineering'}]
filtered_data = pd.DataFrame(data)
print('Filtered data loaded from file')
print(filtered_data)
