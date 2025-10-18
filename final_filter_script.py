import pandas as pd
import random
import string

def create_sample_dataframe():
    """Create a sample DataFrame for demonstration."""
    data = {
        'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve', 'Frank', 'Grace', 'Henry'],
        'Age': [25, 30, 35, 28, 32, 27, 29, 34],
        'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin', 'Madrid', 'Rome'],
        'Salary': [50000, 60000, 70000, 55000, 65000, 58000, 62000, 68000],
        'Department': ['HR', 'Engineering', 'Engineering', 'Marketing', 'HR', 'Finance', 'Finance', 'Engineering']
    }
    return pd.DataFrame(data)

def filter_dataframe(df):
    """Apply some filtering logic to the DataFrame."""
    # Multiple filter conditions as an example
    filtered_df = df[(df['Age'] > 28) & (df['Salary'] > 60000)]
    return filtered_df

def save_filtered_to_random_file(filtered_df, prefix="filtered_data"):
    """Save the filtered DataFrame to a randomly named .py file."""
    # Generate a random filename
    random_filename = prefix + '_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.py'
    
    # Save the filtered DataFrame to the randomly named file using proper Python syntax
    with open(random_filename, 'w') as f:
        f.write("# Filtered DataFrame saved to this file\n")
        f.write("import pandas as pd\n\n")
        # Convert DataFrame to a dictionary format that can be properly reconstructed
        f.write("data = " + str(filtered_df.to_dict('records')) + "\n")
        f.write("filtered_data = pd.DataFrame(data)\n")
        f.write("print('Filtered data loaded from file')\n")
        f.write("print(filtered_data)\n")
        
    return random_filename

def main():
    # Create the sample DataFrame
    df = create_sample_dataframe()
    
    print("Original DataFrame:")
    print(df)
    print("\n")
    
    # Filter the DataFrame
    filtered_df = filter_dataframe(df)
    
    print("Filtered DataFrame (Age > 28 AND Salary > 60000):")
    print(filtered_df)
    
    # Save the filtered DataFrame to a randomly named file
    random_filename = save_filtered_to_random_file(filtered_df)
    
    print(f"\nFiltered DataFrame saved to {random_filename}")
    
    # Also demonstrate other types of filters
    print("\n" + "="*50)
    print("Demonstrating other filter options:")
    
    # Filter by department
    engineering_df = df[df['Department'] == 'Engineering']
    eng_filename = save_filtered_to_random_file(engineering_df, "engineering_team")
    print(f"Engineering team saved to {eng_filename}")
    
    # Filter by salary range
    mid_salary_df = df[(df['Salary'] >= 55000) & (df['Salary'] <= 65000)]
    mid_filename = save_filtered_to_random_file(mid_salary_df, "mid_salary_employees")
    print(f"Mid-salary employees saved to {mid_filename}")

if __name__ == "__main__":
    main()