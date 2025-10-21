import sqlite3
import random
import string

def create_sqlite_table():
    """
    Creates a SQLite table in a randomly named database file.
    """
    # Generate a random database filename
    random_db_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.db'
    
    # Connect to SQLite database (it will be created if it doesn't exist)
    conn = sqlite3.connect(random_db_name)
    cursor = conn.cursor()
    
    # Create a sample table
    table_name = 'users'
    cursor.execute(f'''
        CREATE TABLE {table_name} (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            email TEXT UNIQUE NOT NULL,
            age INTEGER,
            created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        )
    ''')
    
    # Insert some sample data
    sample_data = [
        ('John Doe', 'john@example.com', 30),
        ('Jane Smith', 'jane@example.com', 25),
        ('Bob Johnson', 'bob@example.com', 35)
    ]
    
    cursor.executemany('INSERT INTO users (name, email, age) VALUES (?, ?, ?)', sample_data)
    
    # Commit changes and close connection
    conn.commit()
    conn.close()
    
    print(f"SQLite table 'users' created successfully in {random_db_name}")
    print(f"Sample data inserted into the table.")

if __name__ == "__main__":
    create_sqlite_table()