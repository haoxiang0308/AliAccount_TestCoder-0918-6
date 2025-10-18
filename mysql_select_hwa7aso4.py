#!/usr/bin/env python3
"""
MySQL SELECT Query Script
This script connects to a MySQL database and executes a SELECT query.
"""

import mysql.connector
from mysql.connector import Error
import os
from dotenv import load_dotenv

# Load environment variables if available
load_dotenv()

def connect_to_mysql():
    """
    Establish connection to MySQL database
    Uses environment variables for connection parameters, with defaults
    """
    try:
        connection = mysql.connector.connect(
            host=os.getenv('DB_HOST', 'localhost'),
            port=os.getenv('DB_PORT', 3306),
            database=os.getenv('DB_NAME', 'your_database'),
            user=os.getenv('DB_USER', 'your_username'),
            password=os.getenv('DB_PASSWORD', 'your_password')
        )
        
        if connection.is_connected():
            print("Successfully connected to MySQL database")
            return connection
            
    except Error as e:
        print(f"Error while connecting to MySQL: {e}")
        return None

def execute_select_query(connection, query):
    """
    Execute a SELECT query and return results
    """
    try:
        cursor = connection.cursor()
        cursor.execute(query)
        
        # Fetch all results
        records = cursor.fetchall()
        
        # Get column names
        column_names = [desc[0] for desc in cursor.description]
        
        print(f"Query executed successfully. Found {len(records)} records.")
        print("Columns:", column_names)
        
        # Print results
        for row in records:
            print(row)
            
        return records, column_names
        
    except Error as e:
        print(f"Error executing query: {e}")
        return None, None

def main():
    """
    Main function to connect and execute SELECT query
    """
    # Connect to MySQL
    connection = connect_to_mysql()
    
    if connection:
        try:
            # Example SELECT query - you can modify this as needed
            select_query = "SELECT * FROM information_schema.tables LIMIT 5;"
            
            # Execute the SELECT query
            results, columns = execute_select_query(connection, select_query)
            
            if results:
                print("\nQuery Results:")
                print("-" * 50)
                # Print column headers
                print(" | ".join(f"{col:15}" for col in columns))
                print("-" * 50)
                # Print each row
                for row in results:
                    print(" | ".join(f"{str(val):15}" for val in row))
                    
        except Exception as e:
            print(f"An error occurred: {e}")
        finally:
            # Close the connection
            if connection.is_connected():
                connection.close()
                print("\nMySQL connection is closed")

if __name__ == "__main__":
    main()