import psycopg2
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def get_postgres_connection_code():
    """Return the PostgreSQL connection code as a string"""
    code = '''import psycopg2

def connect_to_postgres(host, database, user, password, port=5432):
    """
    Connect to PostgreSQL database using psycopg2
    
    Args:
        host (str): Database host
        database (str): Database name
        user (str): Username
        password (str): Password
        port (int): Port number (default 5432)
    
    Returns:
        connection: psycopg2 connection object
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
        return connection
        
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
        return None

def main():
    # Example usage - replace these values with your actual database credentials
    HOST = "localhost"  # Replace with your host
    DATABASE = "your_database"  # Replace with your database name
    USER = "your_username"  # Replace with your username
    PASSWORD = "your_password"  # Replace with your password
    PORT = 5432  # Default PostgreSQL port
    
    # Connect to the database
    conn = connect_to_postgres(HOST, DATABASE, USER, PASSWORD, PORT)
    
    if conn:
        # Create a cursor object
        cursor = conn.cursor()
        
        # Example query - you can replace this with your own query
        cursor.execute("SELECT version();")
        db_version = cursor.fetchone()
        print(f"PostgreSQL database version: {db_version[0]}")
        
        # Close cursor and connection
        cursor.close()
        conn.close()
        print("Connection closed.")

if __name__ == "__main__":
    main()
'''
    return code

def main():
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Get the PostgreSQL connection code
    code_content = get_postgres_connection_code()
    
    # Write the code to the randomly named file
    with open(random_filename, 'w') as file:
        file.write(code_content)
    
    print(f"PostgreSQL connection script saved to: {random_filename}")

if __name__ == "__main__":
    main()