import mysql.connector
import random
import string
import os

def generate_mysql_select_script():
    """Generate the content of a MySQL SELECT query script"""
    script_content = '''import mysql.connector

def execute_mysql_select():
    """
    Connects to MySQL and executes a SELECT query
    """
    try:
        # Establish connection to MySQL
        # Note: Replace these connection parameters with your actual MySQL credentials
        connection = mysql.connector.connect(
            host='localhost',          # Replace with your MySQL host
            database='your_database',  # Replace with your database name
            user='your_username',      # Replace with your MySQL username
            password='your_password'   # Replace with your MySQL password
        )
        
        if connection.is_connected():
            cursor = connection.cursor()
            
            # Example SELECT query - replace this with your actual table and query
            select_query = "SELECT * FROM your_table LIMIT 10;"
            cursor.execute(select_query)
            
            # Fetch all records
            records = cursor.fetchall()
            
            print(f"Total number of records: {cursor.rowcount}")
            print("Records:")
            for row in records:
                print(row)
                
    except mysql.connector.Error as e:
        print(f"Error while connecting to MySQL: {e}")
        
    finally:
        # Close connections
        if connection.is_connected():
            cursor.close()
            connection.close()
            print("MySQL connection is closed")

if __name__ == "__main__":
    execute_mysql_select()
'''
    return script_content

def create_random_py_file():
    """Create a Python script with a random name that executes a SELECT query on MySQL"""
    # Generate random filename
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    filename = f"{random_name}.py"
    
    # Get the script content
    script_content = generate_mysql_select_script()
    
    # Write the content to the randomly named file
    filepath = os.path.join("/workspace", filename)
    with open(filepath, 'w') as file:
        file.write(script_content)
    
    print(f"MySQL SELECT query script created successfully: {filepath}")
    return filepath

if __name__ == "__main__":
    created_file = create_random_py_file()
    print(f"Randomly named Python script saved as: {created_file}")