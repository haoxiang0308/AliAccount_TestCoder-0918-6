# Filtered DataFrame saved to this file

import pandas as pd

filtered_data_dict = {'Name': ['Alice', 'David', 'Eva', 'Henry'], 'Age': [25, 28, 22, 27], 'City': ['New York', 'Tokyo', 'Sydney', 'Rome'], 'Salary': [50000, 55000, 45000, 58000]}

# Convert back to DataFrame
df_filtered = pd.DataFrame(filtered_data_dict)
print('Filtered DataFrame:')
print(df_filtered)
