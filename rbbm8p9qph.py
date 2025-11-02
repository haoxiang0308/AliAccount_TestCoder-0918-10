# PostgreSQL connection script using psycopg2

import psycopg2
from psycopg2 import sql

def connect_to_postgresql():
    try:
        # Connection parameters - update these with your actual database details
        connection = psycopg2.connect(
            host="localhost",          # Database host
            database="your_database",  # Database name
            user="your_username",      # Database user
            password="your_password",  # Database password
            port="5432"              # Database port
        )
        
        cursor = connection.cursor()
        
        # Print PostgreSQL version
        cursor.execute('SELECT version();')
        db_version = cursor.fetchone()
        print(f'PostgreSQL database version: {db_version}')
        
        # Additional example query
        cursor.execute('SELECT current_database();')
        current_db = cursor.fetchone()
        print(f'Connected to database: {current_db}')
        
        return connection, cursor
        
    except (Exception, psycopg2.Error) as error:
        print(f'Error while connecting to PostgreSQL: {error}')
        return None, None

def close_connection(connection, cursor):
    if cursor:
        cursor.close()
    if connection:
        connection.close()
        print('PostgreSQL connection is closed')

# Example usage
if __name__ == '__main__':
    conn, cur = connect_to_postgresql()
    if conn and cur:
        # Perform database operations here
        close_connection(conn, cur)

