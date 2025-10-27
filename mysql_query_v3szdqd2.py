#!/usr/bin/env python3
"""
MySQL SELECT Query Script
This script connects to a MySQL database and executes a SELECT query.
"""

import mysql.connector
from mysql.connector import Error
import os


def connect_and_query():
    """
    Connects to MySQL database and executes a SELECT query
    """
    connection = None
    cursor = None
    
    try:
        # Database connection parameters
        # You can set these as environment variables for security
        host = os.getenv('DB_HOST', 'localhost')
        database = os.getenv('DB_NAME', 'your_database')
        user = os.getenv('DB_USER', 'your_username')
        password = os.getenv('DB_PASSWORD', 'your_password')
        port = int(os.getenv('DB_PORT', 3306))
        
        # Establish connection
        connection = mysql.connector.connect(
            host=host,
            database=database,
            user=user,
            password=password,
            port=port
        )
        
        if connection.is_connected():
            print(f"Successfully connected to MySQL database: {database}")
            
            # Create cursor
            cursor = connection.cursor()
            
            # Execute SELECT query
            # Replace 'your_table' with the actual table name you want to query
            select_query = "SELECT * FROM your_table LIMIT 10;"
            cursor.execute(select_query)
            
            # Fetch all records
            records = cursor.fetchall()
            
            # Get column names
            column_names = [desc[0] for desc in cursor.description]
            print(f"Columns: {column_names}")
            print("-" * 50)
            
            # Print records
            for row in records:
                print(row)
                
            print(f"\nTotal records fetched: {len(records)}")
            
    except Error as e:
        print(f"Error while connecting to MySQL: {e}")
        
    finally:
        # Close connections
        if connection and connection.is_connected():
            if cursor:
                cursor.close()
            connection.close()
            print("MySQL connection is closed")


def execute_custom_query(query):
    """
    Executes a custom SELECT query provided as parameter
    """
    connection = None
    cursor = None
    
    try:
        # Database connection parameters
        host = os.getenv('DB_HOST', 'localhost')
        database = os.getenv('DB_NAME', 'your_database')
        user = os.getenv('DB_USER', 'your_username')
        password = os.getenv('DB_PASSWORD', 'your_password')
        port = int(os.getenv('DB_PORT', 3306))
        
        # Establish connection
        connection = mysql.connector.connect(
            host=host,
            database=database,
            user=user,
            password=password,
            port=port
        )
        
        if connection.is_connected():
            cursor = connection.cursor()
            cursor.execute(query)
            
            # Fetch all records
            records = cursor.fetchall()
            
            # Get column names
            column_names = [desc[0] for desc in cursor.description]
            print(f"Columns: {column_names}")
            print("-" * 50)
            
            # Print records
            for row in records:
                print(row)
                
            print(f"\nTotal records fetched: {len(records)}")
            
    except Error as e:
        print(f"Error while executing query: {e}")
        
    finally:
        # Close connections
        if connection and connection.is_connected():
            if cursor:
                cursor.close()
            connection.close()


if __name__ == "__main__":
    print("MySQL SELECT Query Script")
    print("=" * 30)
    
    # Example 1: Execute default query
    print("\nExecuting default SELECT query:")
    connect_and_query()
    
    # Example 2: Execute custom query
    print("\nExecuting custom SELECT query:")
    custom_query = "SELECT * FROM information_schema.tables WHERE table_schema = SCHEMA() LIMIT 5;"
    execute_custom_query(custom_query)