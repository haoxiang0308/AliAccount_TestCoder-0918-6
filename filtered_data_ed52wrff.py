# Filtered DataFrame saved to this file
import pandas as pd

data = {
    'Name': ['Bob', 'David', 'Frank', 'Grace', 'Henry'],
    'Age': [32, 47, 35, 29, 53],
    'City': ['London', 'Tokyo', 'Berlin', 'Rome', 'Madrid'],
    'Salary': [65000, 80000, 70000, 55000, 90000],
}

filtered_data = pd.DataFrame(data)
