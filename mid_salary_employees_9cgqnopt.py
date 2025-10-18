# Filtered DataFrame saved to this file
import pandas as pd

data = [{'Name': 'Bob', 'Age': 30, 'City': 'London', 'Salary': 60000, 'Department': 'Engineering'}, {'Name': 'David', 'Age': 28, 'City': 'Tokyo', 'Salary': 55000, 'Department': 'Marketing'}, {'Name': 'Eve', 'Age': 32, 'City': 'Sydney', 'Salary': 65000, 'Department': 'HR'}, {'Name': 'Frank', 'Age': 27, 'City': 'Berlin', 'Salary': 58000, 'Department': 'Finance'}, {'Name': 'Grace', 'Age': 29, 'City': 'Madrid', 'Salary': 62000, 'Department': 'Finance'}]
filtered_data = pd.DataFrame(data)
print('Filtered data loaded from file')
print(filtered_data)
