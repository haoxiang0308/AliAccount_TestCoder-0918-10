import psycopg2
from psycopg2 import sql
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

def postgres_connection_example():
    """
    Example function to connect to PostgreSQL using psycopg2
    """
    try:
        # Connection parameters - update these with your actual database details
        connection = psycopg2.connect(
            host="localhost",          # Database host
            database="your_database",  # Database name
            user="your_username",      # Database user
            password="your_password",  # Database password
            port="5432"               # Database port
        )
        
        cursor = connection.cursor()
        
        # Print PostgreSQL version
        cursor.execute("SELECT version();")
        db_version = cursor.fetchone()
        print(f"PostgreSQL database version: {db_version}")
        
        # Example: List all tables
        cursor.execute("SELECT table_name FROM information_schema.tables WHERE table_schema = 'public';")
        tables = cursor.fetchall()
        print(f"Tables in the database: {tables}")
        
        return connection
        
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
        return None

def save_connection_script():
    """Save the PostgreSQL connection script to a randomly named .py file"""
    script_content = '''import psycopg2
from psycopg2 import sql

def connect_to_postgres(host, database, user, password, port="5432"):
    """
    Connect to PostgreSQL database
    :param host: Database host
    :param database: Database name
    :param user: Database user
    :param password: Database password
    :param port: Database port (default 5432)
    :return: Connection object or None
    """
    try:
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

def close_connection(connection):
    """Close the database connection"""
    if connection:
        connection.close()
        print("PostgreSQL connection closed")

# Example usage:
# conn = connect_to_postgres("localhost", "mydb", "myuser", "mypassword")
# if conn:
#     close_connection(conn)
'''
    
    # Generate a random filename
    random_filename = generate_random_filename()
    full_path = f"/workspace/{random_filename}"
    
    # Write the script to the randomly named file
    with open(full_path, 'w') as file:
        file.write(script_content)
    
    print(f"PostgreSQL connection script saved to: {full_path}")
    return full_path

if __name__ == "__main__":
    # Create and save the connection script to a randomly named file
    saved_file = save_connection_script()
    
    # Also demonstrate a connection (will fail without proper credentials)
    print("\\nAttempting to connect to PostgreSQL (this will fail without proper credentials):")
    conn = postgres_connection_example()
    if conn:
        conn.close()