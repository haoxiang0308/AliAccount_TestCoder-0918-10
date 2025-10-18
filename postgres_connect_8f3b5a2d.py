#!/usr/bin/env python3
"""
Python script to connect to PostgreSQL using psycopg2
"""
import psycopg2
from psycopg2 import sql
import os

def connect_to_postgres():
    """
    Connect to PostgreSQL database using psycopg2
    Connection parameters can be passed as environment variables or hardcoded
    """
    try:
        # Connection parameters - you can modify these as needed
        connection_params = {
            'host': os.getenv('DB_HOST', 'localhost'),
            'database': os.getenv('DB_NAME', 'postgres'),
            'user': os.getenv('DB_USER', 'postgres'),
            'password': os.getenv('DB_PASSWORD', 'password'),
            'port': os.getenv('DB_PORT', '5432')
        }
        
        # Establish the connection
        conn = psycopg2.connect(**connection_params)
        
        # Create a cursor object
        cursor = conn.cursor()
        
        # Execute a simple query to test the connection
        cursor.execute('SELECT version();')
        db_version = cursor.fetchone()
        print(f"Successfully connected to PostgreSQL!")
        print(f"PostgreSQL version: {db_version[0]}")
        
        # Close cursor and connection
        cursor.close()
        conn.close()
        
        return True
        
    except psycopg2.Error as error:
        print(f"Error connecting to PostgreSQL: {error}")
        return False
    except Exception as error:
        print(f"Unexpected error: {error}")
        return False

if __name__ == "__main__":
    connect_to_postgres()