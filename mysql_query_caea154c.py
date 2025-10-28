import mysql.connector

def execute_mysql_select():
    """
    Connects to MySQL and executes a SELECT query
    """
    try:
        # Database connection parameters - these should be configured based on your setup
        config = {
            'user': 'your_username',
            'password': 'your_password',
            'host': 'localhost',  # or your MySQL server address
            'database': 'your_database',
            'raise_on_warnings': True
        }
        
        # Establish connection
        cnx = mysql.connector.connect(**config)
        cursor = cnx.cursor()
        
        # Example SELECT query - modify as needed
        query = "SELECT * FROM your_table LIMIT 10;"
        cursor.execute(query)
        
        # Fetch all results
        results = cursor.fetchall()
        
        # Print results
        for row in results:
            print(row)
        
        # Close connections
        cursor.close()
        cnx.close()
        
        print(f"Query executed successfully. Found {len(results)} rows.")
        
    except mysql.connector.Error as err:
        print(f"Error: {err}")
        if 'cnx' in locals():
            cnx.close()

if __name__ == "__main__":
    execute_mysql_select()
