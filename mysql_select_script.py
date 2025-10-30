import mysql.connector
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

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

def create_random_script_file():
    """
    Create a Python script file with MySQL SELECT query code
    """
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Content of the MySQL SELECT script
    script_content = '''import mysql.connector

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
'''
    
    # Write the content to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script created: {random_filename}")
    return random_filename

if __name__ == "__main__":
    # Create the randomly named script file
    created_file = create_random_script_file()
    
    # Execute the SELECT query from this script
    execute_mysql_select()