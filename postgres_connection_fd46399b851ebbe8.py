import psycopg2
from psycopg2 import sql
import os
from typing import Optional

def connect_to_postgresql(
    host: str = "localhost",
    database: str = "postgres",
    user: str = "postgres",
    password: str = "",
    port: int = 5432
) -> Optional[psycopg2.extensions.connection]:
    """
    Connect to PostgreSQL database using psycopg2
    
    Args:
        host: Database host address
        database: Name of the database to connect to
        user: Database user name
        password: Password for the user
        port: Port number to connect to
    
    Returns:
        Connection object if successful, None otherwise
    """
    try:
        # Create connection string
        connection = psycopg2.connect(
            host=host,
            database=database,
            user=user,
            password=password,
            port=port
        )
        
        print("Successfully connected to PostgreSQL database")
        return connection
        
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
        return None

def execute_query(connection: psycopg2.extensions.connection, query: str):
    """
    Execute a query on the given connection
    
    Args:
        connection: Active PostgreSQL connection
        query: SQL query to execute
    """
    try:
        cursor = connection.cursor()
        cursor.execute(query)
        
        # If it's a SELECT query, fetch results
        if query.strip().upper().startswith("SELECT"):
            results = cursor.fetchall()
            for row in results:
                print(row)
        
        # Commit the transaction for non-SELECT queries
        else:
            connection.commit()
            print("Query executed successfully")
            
        cursor.close()
        
    except psycopg2.Error as e:
        print(f"Error executing query: {e}")
        connection.rollback()

def main():
    # Example usage
    # You can set environment variables for security
    host = os.getenv("DB_HOST", "localhost")
    database = os.getenv("DB_NAME", "postgres")
    user = os.getenv("DB_USER", "postgres")
    password = os.getenv("DB_PASSWORD", "")  # In production, use secure methods to handle passwords
    port = int(os.getenv("DB_PORT", "5432"))
    
    # Connect to the database
    conn = connect_to_postgresql(host, database, user, password, port)
    
    if conn:
        # Example query - you can replace this with your actual query
        execute_query(conn, "SELECT version();")
        
        # Close the connection
        conn.close()
        print("Connection closed")

if __name__ == "__main__":
    main()