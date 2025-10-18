import pandas as pd
import random
import string
import pickle

# Create a sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve', 'Frank'],
    'Age': [25, 30, 35, 28, 32, 27],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin'],
    'Salary': [50000, 60000, 70000, 55000, 65000, 58000]
}

df = pd.DataFrame(data)

print("Original DataFrame:")
print(df)
print("\n")

# Filter the DataFrame (for example, people older than 28)
filtered_df = df[df['Age'] > 28]

print("Filtered DataFrame (Age > 28):")
print(filtered_df)

# Generate a random filename
random_filename = 'filtered_data_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.py'

# Save the filtered DataFrame to the randomly named file using proper Python syntax
with open(random_filename, 'w') as f:
    f.write("# Filtered DataFrame saved to this file\n")
    f.write("import pandas as pd\n\n")
    # Convert DataFrame to a dictionary format that can be properly reconstructed
    f.write("data = " + str(filtered_df.to_dict('records')) + "\n")
    f.write("filtered_data = pd.DataFrame(data)\n")
    f.write("print('Filtered data loaded from file')\n")
    f.write("print(filtered_data)\n")

print(f"\nFiltered DataFrame saved to {random_filename}")