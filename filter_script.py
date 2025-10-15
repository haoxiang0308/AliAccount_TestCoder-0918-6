import pandas as pd
import random
import string
import os

# Create a sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eva', 'Frank', 'Grace', 'Henry'],
    'Age': [25, 30, 35, 28, 22, 40, 33, 27],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin', 'Madrid', 'Rome'],
    'Salary': [50000, 60000, 70000, 55000, 45000, 80000, 65000, 58000]
}

df = pd.DataFrame(data)

# Filter the DataFrame: select people older than 27
filtered_df = df[df['Age'] > 27]

print("Original DataFrame:")
print(df)
print("\nFiltered DataFrame (Age > 27):")
print(filtered_df)

# Generate a random filename
def generate_random_filename(extension='.py'):
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}{extension}"

# Create the content to save
content_to_save = f'''# Filtered DataFrame
import pandas as pd

# Data for filtered DataFrame
data = {filtered_df.to_dict('records')}

# Create the filtered DataFrame
filtered_df = pd.DataFrame(data)

print("Filtered DataFrame loaded from randomly named file:")
print(filtered_df)
'''

# Generate a random filename and save the filtered DataFrame
random_filename = generate_random_filename()
with open(random_filename, 'w') as file:
    file.write(content_to_save)

print(f"\nFiltered DataFrame has been saved to {random_filename}")