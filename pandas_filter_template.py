import pandas as pd
import random
import string
import os

def filter_and_save_dataframe(df, filter_condition, output_prefix="filtered_script_"):
    """
    Filter a DataFrame based on a condition and save the result to a randomly named .py file
    
    Parameters:
    df: pandas DataFrame to filter
    filter_condition: function that takes a DataFrame and returns a filtered DataFrame
    output_prefix: prefix for the randomly generated filename
    
    Returns:
    str: name of the generated file
    """
    # Apply the filter condition
    filtered_df = filter_condition(df)
    
    # Generate a random filename
    random_filename = output_prefix + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.py'
    
    # Save the filtered DataFrame to a new Python file
    with open(random_filename, 'w') as f:
        f.write("# This script was randomly generated\n")
        f.write("import pandas as pd\n\n")
        f.write("# Filtered DataFrame as a dictionary\n")
        f.write(f"filtered_data = {filtered_df.to_dict('records')}\n\n")
        f.write("# Convert back to DataFrame\n")
        f.write("df_filtered = pd.DataFrame(filtered_data)\n")
        f.write("print('Filtered DataFrame loaded from randomly named file:')\n")
        f.write("print(df_filtered)\n")
    
    return random_filename

# Example usage
if __name__ == "__main__":
    # Create a sample DataFrame
    data = {
        'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve', 'Frank', 'Grace', 'Henry'],
        'Age': [25, 30, 35, 28, 32, 27, 31, 29],
        'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin', 'Madrid', 'Rome'],
        'Salary': [50000, 60000, 70000, 55000, 65000, 52000, 68000, 58000]
    }

    df = pd.DataFrame(data)

    # Define a filter condition (e.g., people older than 28)
    def age_filter(dataframe):
        return dataframe[dataframe['Age'] > 28]

    print("Original DataFrame:")
    print(df)
    
    # Filter and save to random file
    generated_filename = filter_and_save_dataframe(df, age_filter)
    
    print(f"\nFiltered DataFrame saved to {generated_filename}")
    print("The new file contains the filtered data as a pandas DataFrame.")