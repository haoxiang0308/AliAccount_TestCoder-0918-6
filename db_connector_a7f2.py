import psycopg2
from psycopg2 import sql
import os
from typing import Optional

def connect_to_postgres(
    host: str = "localhost",
    database: str = "your_database",
    user: str = "your_username",
    password: str = "your_password",
    port: int = 5432
) -> Optional[psycopg2.extensions.connection]:
    """
    Connect to PostgreSQL database using psycopg2
    
    Args:
        host: Database host address
        database: Name of the database
        user: Database user
        password: User password
        port: Database port number
    
    Returns:
        Connection object if successful, None otherwise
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
    # Example usage
    # You can set these values as environment variables for security
    db_host = os.getenv("DB_HOST", "localhost")
    db_name = os.getenv("DB_NAME", "your_database")
    db_user = os.getenv("DB_USER", "your_username")
    db_password = os.getenv("DB_PASSWORD", "your_password")
    db_port = int(os.getenv("DB_PORT", 5432))
    
    # Connect to the database
    conn = connect_to_postgres(
        host=db_host,
        database=db_name,
        user=db_user,
        password=db_password,
        port=db_port
    )
    
    if conn:
        # Perform database operations here
        cursor = conn.cursor()
        
        # Example query
        cursor.execute("SELECT version();")
        db_version = cursor.fetchone()
        print(f"PostgreSQL version: {db_version[0]}")
        
        # Close connections
        cursor.close()
        conn.close()
        print("Database connection closed.")

if __name__ == "__main__":
    main()