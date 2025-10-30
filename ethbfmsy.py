#!/usr/bin/env python3
"""
MySQL SELECT Query Script

This script connects to a MySQL database and executes a SELECT query.
"""

import mysql.connector
from mysql.connector import Error
import os
from dotenv import load_dotenv

# Load environment variables if a .env file exists
load_dotenv()

def connect_to_mysql():
    """
    Establish a connection to the MySQL database.
    You can configure connection parameters through environment variables
    or modify the connection parameters directly.
    """
    try:
        # Connection parameters - you can modify these as needed
        connection = mysql.connector.connect(
            host=os.getenv('MYSQL_HOST', 'localhost'),
            port=os.getenv('MYSQL_PORT', 3306),
            database=os.getenv('MYSQL_DATABASE', 'your_database'),
            user=os.getenv('MYSQL_USER', 'your_username'),
            password=os.getenv('MYSQL_PASSWORD', 'your_password')
        )
        
        if connection.is_connected():
            print("Successfully connected to MySQL database")
            return connection
            
    except Error as e:
        print(f"Error while connecting to MySQL: {e}")
        return None

def execute_select_query(connection, query):
    """
    Execute a SELECT query on the provided MySQL connection.
    
    Args:
        connection: MySQL connection object
        query: SQL SELECT query string
    
    Returns:
        List of tuples containing the query results
    """
    try:
        cursor = connection.cursor()
        cursor.execute(query)
        
        # Fetch all results
        records = cursor.fetchall()
        
        # Get column names
        column_names = [desc[0] for desc in cursor.description]
        
        print(f"Total number of rows: {cursor.rowcount}")
        print(f"Column names: {column_names}")
        
        return records, column_names
        
    except Error as e:
        print(f"Error while executing SELECT query: {e}")
        return None, None

def main():
    """
    Main function to connect to MySQL and execute a SELECT query.
    """
    # Connect to MySQL
    connection = connect_to_mysql()
    
    if connection is None:
        print("Failed to connect to MySQL. Exiting.")
        return
    
    try:
        # Example SELECT query - modify this as needed
        select_query = "SELECT * FROM your_table_name LIMIT 10;"
        
        # Execute the SELECT query
        results, columns = execute_select_query(connection, select_query)
        
        if results:
            print("\nQuery Results:")
            print("-" * 50)
            
            # Print the results
            for row in results:
                print(row)
                
        else:
            print("No results returned or query execution failed.")
    
    finally:
        # Close the connection
        if connection.is_connected():
            connection.close()
            print("\nMySQL connection is closed")

if __name__ == "__main__":
    main()