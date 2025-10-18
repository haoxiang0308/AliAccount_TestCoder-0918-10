import psycopg2
from psycopg2 import sql
import os
from dotenv import load_dotenv

# Load environment variables from .env file
load_dotenv()

def connect_to_postgres():
    """
    Connect to PostgreSQL database using psycopg2
    """
    try:
        # Database connection parameters
        connection = psycopg2.connect(
            host=os.getenv('DB_HOST', 'localhost'),
            database=os.getenv('DB_NAME', 'your_database'),
            user=os.getenv('DB_USER', 'your_username'),
            password=os.getenv('DB_PASSWORD', 'your_password'),
            port=os.getenv('DB_PORT', '5432')
        )
        
        # Create a cursor object
        cursor = connection.cursor()
        
        # Execute a simple query to test the connection
        cursor.execute("SELECT version();")
        db_version = cursor.fetchone()
        print(f"Successfully connected to PostgreSQL database")
        print(f"PostgreSQL database version: {db_version[0]}")
        
        return connection, cursor
        
    except psycopg2.Error as error:
        print(f"Error connecting to PostgreSQL database: {error}")
        return None, None

def close_connection(connection, cursor):
    """
    Close the database connection and cursor
    """
    if cursor:
        cursor.close()
    if connection:
        connection.close()
        print("PostgreSQL connection is closed")

# Example usage
if __name__ == "__main__":
    conn, cur = connect_to_postgres()
    
    if conn and cur:
        # Perform database operations here
        # For example, you can execute queries:
        # cur.execute("SELECT * FROM your_table;")
        # results = cur.fetchall()
        # print(results)
        
        # Close the connection
        close_connection(conn, cur)