import sqlite3
import random
import string

# Generate a random filename
random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
filename = f'{random_name}.py'

# Create the Python script content
script_content = """import sqlite3

# Connect to SQLite database (or create it if it doesn't exist)
conn = sqlite3.connect('example.db')
cursor = conn.cursor()

# Create a table
cursor.execute('''CREATE TABLE IF NOT EXISTS users (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    age INTEGER
)''')

# Commit the changes and close the connection
conn.commit()
conn.close()

print('Table created successfully!')
"""

# Write the script to the randomly named file
with open(filename, 'w') as f:
    f.write(script_content)

print(f'Script saved to {filename}')