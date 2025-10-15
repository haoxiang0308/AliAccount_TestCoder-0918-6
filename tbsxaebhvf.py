# Filtered DataFrame saved to this file
import pandas as pd

filtered_data = {'Name': {0: 'Alice', 3: 'David', 4: 'Eva', 7: 'Henry'}, 'Age': {0: 25, 3: 28, 4: 22, 7: 27}, 'City': {0: 'New York', 3: 'Tokyo', 4: 'Sydney', 7: 'Rome'}, 'Salary': {0: 50000, 3: 55000, 4: 45000, 7: 52000}}

filtered_df = pd.DataFrame(filtered_data)
print('Filtered DataFrame:')
print(filtered_df)
