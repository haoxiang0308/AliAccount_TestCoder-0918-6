import pandas as pd
import random
import string

# Create a sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve', 'Frank', 'Grace', 'Henry'],
    'Age': [25, 30, 35, 28, 22, 45, 33, 29],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin', 'Madrid', 'Rome'],
    'Salary': [50000, 60000, 70000, 55000, 45000, 80000, 65000, 58000]
}

df = pd.DataFrame(data)

# Filter the DataFrame - for example, people older than 28
filtered_df = df[df['Age'] > 28]

print("Original DataFrame:")
print(df)
print("\nFiltered DataFrame (Age > 28):")
print(filtered_df)

# Generate a random filename
random_filename = 'filtered_data_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.py'

# Save the filtered DataFrame to the randomly named .py file as executable Python code
with open(random_filename, 'w') as f:
    f.write("# Filtered DataFrame saved to this file\n")
    f.write("# Generated on demand with filtered data\n\n")
    f.write("import pandas as pd\n\n")
    
    # Convert DataFrame to a dictionary format that can be reconstructed
    f.write("data = ")
    f.write(str(filtered_df.to_dict('records')))
    f.write("\n\n")
    
    f.write("# Reconstruct the DataFrame\n")
    f.write("filtered_df = pd.DataFrame(data)\n\n")
    
    f.write("print('Filtered DataFrame loaded:')\n")
    f.write("print(filtered_df)\n")

print(f"\nFiltered DataFrame saved to {random_filename}")

# Verify by importing and running the generated file
print("\nVerifying by running the generated file...")
exec(open(random_filename).read())