import psycopg2
from psycopg2 import sql
import random
import string

def generate_random_name():
    """Generate a random string for testing purposes"""
    return ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))

def connect_to_postgres():
    """
    Connect to PostgreSQL database using psycopg2
    """
    try:
        # Connection parameters - these would need to be updated with actual values
        connection = psycopg2.connect(
            host="localhost",          # Database host
            database="your_database",  # Database name
            user="your_username",      # Database user
            password="your_password",  # Database password
            port="5432"               # Database port
        )
        
        print("Successfully connected to PostgreSQL database!")
        
        # Create a cursor object
        cursor = connection.cursor()
        
        # Execute a simple query to test the connection
        cursor.execute("SELECT version();")
        db_version = cursor.fetchone()
        print(f"PostgreSQL database version: {db_version[0]}")
        
        # Create a test table with a random name
        random_table_name = generate_random_name()
        create_table_query = sql.SQL("""
            CREATE TABLE IF NOT EXISTS {} (
                id SERIAL PRIMARY KEY,
                name VARCHAR(100),
                created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
            )
        """).format(sql.Identifier(random_table_name))
        
        cursor.execute(create_table_query)
        print(f"Created table: {random_table_name}")
        
        # Insert a test record
        insert_query = sql.SQL("""
            INSERT INTO {} (name) VALUES (%s)
        """).format(sql.Identifier(random_table_name))
        
        cursor.execute(insert_query, (f"Test record from {random_table_name}",))
        print("Inserted a test record")
        
        # Commit the changes
        connection.commit()
        
        # Fetch and print the inserted record
        select_query = sql.SQL("SELECT * FROM {}").format(sql.Identifier(random_table_name))
        cursor.execute(select_query)
        records = cursor.fetchall()
        print("Records in the table:")
        for record in records:
            print(record)
        
        # Close the cursor and connection
        cursor.close()
        connection.close()
        print("PostgreSQL connection is closed")
        
    except psycopg2.Error as error:
        print(f"Error while connecting to PostgreSQL: {error}")
        if connection:
            connection.close()
            print("PostgreSQL connection is closed due to error")

if __name__ == "__main__":
    connect_to_postgres()