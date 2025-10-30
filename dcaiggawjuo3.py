import sqlite3
import random
import string

def create_sqlite_table():
    """Creates a SQLite database and a sample table."""
    # Generate a random database name
    db_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.db'
    
    # Connect to SQLite database (creates it if it doesn't exist)
    conn = sqlite3.connect(db_name)
    cursor = conn.cursor()
    
    # Create a sample table
    table_name = ''.join(random.choices(string.ascii_lowercase, k=8))
    cursor.execute(f'''
        CREATE TABLE IF NOT EXISTS {table_name} (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            age INTEGER,
            email TEXT UNIQUE,
            created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        )
    ''')
    
    # Insert some sample data
    sample_data = [
        ('John Doe', 30, 'john@example.com'),
        ('Jane Smith', 25, 'jane@example.com'),
        ('Bob Johnson', 35, 'bob@example.com')
    ]
    
    cursor.executemany(f'INSERT INTO {table_name} (name, age, email) VALUES (?, ?, ?)', sample_data)
    
    # Commit changes and close connection
    conn.commit()
    conn.close()
    
    print(f"Database '{db_name}' created with table '{table_name}' containing {len(sample_data)} records.")

if __name__ == "__main__":
    create_sqlite_table()