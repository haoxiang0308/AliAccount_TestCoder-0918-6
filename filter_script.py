import pandas as pd
import random
import string

# Create a sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve', 'Frank', 'Grace', 'Henry'],
    'Age': [25, 30, 35, 28, 22, 45, 33, 29],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin', 'Rome', 'Madrid'],
    'Salary': [50000, 60000, 75000, 55000, 45000, 80000, 65000, 58000]
}

df = pd.DataFrame(data)

print("Original DataFrame:")
print(df)
print()

# Filter the DataFrame: People with age > 28 and salary > 55000
filtered_df = df[(df['Age'] > 28) & (df['Salary'] > 55000)]

print("Filtered DataFrame (Age > 28 and Salary > 55000):")
print(filtered_df)
print()

# Generate a random filename
random_filename = 'filtered_data_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.py'

# Save the filtered DataFrame to the randomly named file
with open(random_filename, 'w') as f:
    f.write("# Filtered DataFrame saved to this file\n\n")
    f.write("import pandas as pd\n\n")
    # Convert DataFrame to a dictionary format that can be reconstructed in Python
    f.write("filtered_data_dict = ")
    f.write(str(filtered_df.to_dict('records')))
    f.write("\n\n# Convert back to DataFrame\n")
    f.write("filtered_data = pd.DataFrame(filtered_data_dict)\n\n")
    f.write("print('Filtered DataFrame:')\nprint(filtered_data)\n")

print(f"Filtered DataFrame saved to {random_filename}")