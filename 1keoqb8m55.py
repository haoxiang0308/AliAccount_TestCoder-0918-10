import psycopg2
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
