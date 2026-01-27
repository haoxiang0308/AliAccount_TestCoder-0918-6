# Filtered DataFrame
import pandas as pd

filtered_data = {
    'name': ['Charlie', 'Eve'],
    'age': [35, 32],
    'city': ['Chicago', 'Phoenix'],
}

filtered_df = pd.DataFrame(filtered_data)

print("Filtered DataFrame:")
print(filtered_df)
