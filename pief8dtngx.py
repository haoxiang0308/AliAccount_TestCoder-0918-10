import sqlite3
import os

def create_database_and_table():
    """
    Creates a SQLite database and a sample table
    """
    # Create a connection to the SQLite database (or create it if it doesn't exist)
    conn = sqlite3.connect('sample_database.db')
    
    # Create a cursor object to execute SQL commands
    cursor = conn.cursor()
    
    # Define the SQL command to create a table
    create_table_query = '''
    CREATE TABLE IF NOT EXISTS employees (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        age INTEGER,
        department TEXT,
        salary REAL
    );
    '''
    
    # Execute the SQL command to create the table
    cursor.execute(create_table_query)
    
    # Commit the changes to the database
    conn.commit()
    
    # Insert some sample data
    sample_data = [
        ('John Doe', 30, 'Engineering', 75000.0),
        ('Jane Smith', 28, 'Marketing', 65000.0),
        ('Robert Johnson', 35, 'Sales', 70000.0),
        ('Emily Davis', 32, 'HR', 60000.0)
    ]
    
    insert_query = '''
    INSERT INTO employees (name, age, department, salary)
    VALUES (?, ?, ?, ?)
    '''
    
    cursor.executemany(insert_query, sample_data)
    
    # Commit the changes
    conn.commit()
    
    # Query the table to verify the data
    cursor.execute("SELECT * FROM employees")
    rows = cursor.fetchall()
    
    print("Data inserted successfully:")
    for row in rows:
        print(row)
    
    # Close the cursor and connection
    cursor.close()
    conn.close()

if __name__ == "__main__":
    print("Creating SQLite database and table...")
    create_database_and_table()
    print("Database and table created successfully!")