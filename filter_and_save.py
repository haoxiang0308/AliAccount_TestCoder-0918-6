import pandas as pd
import random
import string

# Create a sample DataFrame
data = {
    'name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve'],
    'age': [25, 30, 35, 28, 32],
    'city': ['New York', 'Los Angeles', 'Chicago', 'Houston', 'Phoenix']
}
df = pd.DataFrame(data)

# Filter the DataFrame (example: age > 30)
filtered_df = df[df['age'] > 30]

# Generate a random filename
def generate_random_filename(length=8):
    letters = string.ascii_lowercase
    return ''.join(random.choice(letters) for i in range(length)) + '.py'

random_filename = generate_random_filename()

# Save the filtered DataFrame to a .py file
with open(random_filename, 'w') as f:
    f.write('# Filtered DataFrame\n')
    f.write('import pandas as pd\n\n')
    f.write('filtered_data = {\n')
    for col in filtered_df.columns:
        f.write(f"    '{col}': {filtered_df[col].tolist()},\n")
    f.write('}\n')
    f.write('\n')
    f.write('filtered_df = pd.DataFrame(filtered_data)\n')
    f.write('\n')
    f.write('print("Filtered DataFrame:")\n')
    f.write('print(filtered_df)\n')

print(f"Filtered DataFrame saved to {random_filename}")
print("\nOriginal DataFrame:")
print(df)
print("\nFiltered DataFrame (age > 30):")
print(filtered_df)
