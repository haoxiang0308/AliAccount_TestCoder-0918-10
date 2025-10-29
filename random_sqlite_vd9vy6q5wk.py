import sqlite3
import random
import string

# Generate a random table name
def generate_random_table_name():
    return 'table_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))

# Create a connection to SQLite database (or create it if it doesn't exist)
conn = sqlite3.connect('example.db')

# Create a cursor object
cursor = conn.cursor()

# Generate a random table name
table_name = generate_random_table_name()

# Create a table with some example columns
create_table_query = f"""
CREATE TABLE {table_name} (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    age INTEGER,
    email TEXT UNIQUE
);
"""

cursor.execute(create_table_query)

# Commit the changes and close the connection
conn.commit()
conn.close()

print(f"SQLite table '{table_name}' created successfully!")