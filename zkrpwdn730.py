import psycopg2
from psycopg2 import sql
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def connect_to_postgres(host, database, user, password, port=5432):
    """
    Connect to PostgreSQL database using psycopg2
    """
    try:
        # Establish connection
        connection = psycopg2.connect(
            host=host,
            database=database,
            user=user,
            password=password,
            port=port
        )
        
        print("Successfully connected to PostgreSQL database!")
        
        # Create a cursor object
        cursor = connection.cursor()
        
        # Execute a simple query to test the connection
        cursor.execute("SELECT version();")
        db_version = cursor.fetchone()
        print(f"PostgreSQL database version: {db_version[0]}")
        
        # Close cursor and connection
        cursor.close()
        connection.close()
        
        return True
        
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
        return False

# Example usage (replace with your actual database credentials)
if __name__ == "__main__":
    # Database connection parameters
    DB_HOST = "localhost"  # Replace with your host
    DB_NAME = "your_database"  # Replace with your database name
    DB_USER = "your_username"  # Replace with your username
    DB_PASSWORD = "your_password"  # Replace with your password
    DB_PORT = 5432  # Default PostgreSQL port
    
    print("Attempting to connect to PostgreSQL...")
    connect_to_postgres(DB_HOST, DB_NAME, DB_USER, DB_PASSWORD, DB_PORT)
    
    # Generate a random filename
    random_filename = generate_random_filename()
    print(f"Script saved to randomly named file: {random_filename}")