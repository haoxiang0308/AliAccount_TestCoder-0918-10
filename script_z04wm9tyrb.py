import sqlite3
import random
import string

def create_database_with_table():
    # Generate a random table name
    table_name = 'table_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    
    # Create/connect to SQLite database
    conn = sqlite3.connect('example.db')
    cursor = conn.cursor()
    
    # Create a sample table with a few columns
    create_table_query = f'''
    CREATE TABLE IF NOT EXISTS {table_name} (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        age INTEGER,
        email TEXT UNIQUE,
        created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    )
    '''
    
    cursor.execute(create_table_query)
    print(f"Table '{table_name}' created successfully!")
    
    # Insert some sample data
    sample_data = [
        ('Alice Johnson', 30, 'alice@example.com'),
        ('Bob Smith', 25, 'bob@example.com'),
        ('Charlie Brown', 35, 'charlie@example.com')
    ]
    
    insert_query = f"INSERT INTO {table_name} (name, age, email) VALUES (?, ?, ?)"
    cursor.executemany(insert_query, sample_data)
    
    # Commit changes and close connection
    conn.commit()
    print(f"Sample data inserted into '{table_name}'")
    
    # Display the created table data
    cursor.execute(f"SELECT * FROM {table_name}")
    rows = cursor.fetchall()
    print(f"Data in table '{table_name}':")
    for row in rows:
        print(row)
    
    conn.close()

if __name__ == "__main__":
    create_database_with_table()