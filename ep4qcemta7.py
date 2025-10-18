import psycopg2
from psycopg2 import sql

def connect_to_postgres(host, database, user, password, port=5432):
    """
    Connect to PostgreSQL database using psycopg2
    """
    try:
        # Establish the connection
        connection = psycopg2.connect(
            host=host,
            database=database,
            user=user,
            password=password,
            port=port
        )
        
        # Create a cursor object
        cursor = connection.cursor()
        
        # Execute a simple query to test the connection
        cursor.execute('SELECT version();')
        db_version = cursor.fetchone()
        print(f'Connected to PostgreSQL database!')
        print(f'PostgreSQL version: {db_version[0]}')
        
        return connection, cursor
        
    except psycopg2.Error as e:
        print(f'Error connecting to PostgreSQL: {e}')
        return None, None

def main():
    # Database connection parameters (these would typically come from environment variables)
    HOST = 'localhost'  # or your database host
    DATABASE = 'your_database_name'
    USER = 'your_username'
    PASSWORD = 'your_password'
    PORT = 5432  # default PostgreSQL port
    
    # Connect to the database
    conn, cur = connect_to_postgres(HOST, DATABASE, USER, PASSWORD, PORT)
    
    if conn and cur:
        # Perform database operations here
        # For example, you could execute queries, insert data, etc.
        
        # Close the cursor and connection
        cur.close()
        conn.close()
        print('PostgreSQL connection closed.')

if __name__ == '__main__':
    main()
