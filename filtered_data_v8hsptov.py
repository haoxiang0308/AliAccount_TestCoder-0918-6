# Filtered DataFrame saved to this file
import pandas as pd

data = [{'Name': 'Charlie', 'Age': 35, 'City': 'Paris', 'Salary': 70000, 'Department': 'Engineering'}, {'Name': 'Eve', 'Age': 32, 'City': 'Sydney', 'Salary': 65000, 'Department': 'HR'}, {'Name': 'Grace', 'Age': 29, 'City': 'Madrid', 'Salary': 62000, 'Department': 'Finance'}, {'Name': 'Henry', 'Age': 34, 'City': 'Rome', 'Salary': 68000, 'Department': 'Engineering'}]
filtered_data = pd.DataFrame(data)
print('Filtered data loaded from file')
print(filtered_data)
