import sqlite3
import random
import string

def create_random_table_name():
    """Generate a random table name."""
    letters = string.ascii_lowercase
    return ''.join(random.choice(letters) for i in range(10))

def create_table(db_name='example.db'):
    """Create a SQLite table with a random name."""
    conn = sqlite3.connect(db_name)
    cursor = conn.cursor()
    
    table_name = create_random_table_name()
    
    # Create table with some example columns
    create_table_query = f'''
    CREATE TABLE IF NOT EXISTS {table_name} (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        age INTEGER,
        email TEXT UNIQUE
    );
    '''
    
    cursor.execute(create_table_query)
    conn.commit()
    conn.close()
    
    print(f"Table '{table_name}' created successfully in {db_name}")

if __name__ == "__main__":
    create_table()