import mysql.connector

def execute_mysql_select():
    """
    Connect to MySQL and execute a SELECT query
    """
    try:
        # Database connection parameters - update these with your actual database credentials
        config = {
            'user': 'your_username',
            'password': 'your_password',
            'host': 'localhost',  # or your MySQL server address
            'database': 'your_database',
            'raise_on_warnings': True
        }

        # Establish connection
        connection = mysql.connector.connect(**config)
        cursor = connection.cursor()

        # Execute a SELECT query (example - replace with your actual query)
        query = "SELECT * FROM your_table LIMIT 10;"
        cursor.execute(query)

        # Fetch all results
        results = cursor.fetchall()

        # Print the results
        for row in results:
            print(row)

        # Get column names
        column_names = [desc[0] for desc in cursor.description]
        print(f"Columns: {column_names}")

    except mysql.connector.Error as err:
        print(f"Error: {err}")
    
    finally:
        # Close connections if they were created
        try:
            if cursor:
                cursor.close()
        except NameError:
            pass  # cursor was not defined
        
        try:
            if connection:
                connection.close()
        except NameError:
            pass  # connection was not defined

if __name__ == "__main__":
    execute_mysql_select()
