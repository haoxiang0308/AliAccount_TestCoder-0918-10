#!/usr/bin/env python3
"""
This script creates a SQLite table in a database file.
"""

import sqlite3
import os

def create_database_and_table():
    """Create a SQLite database and a sample table."""
    # Database file name
    db_name = "sample_database.db"
    
    # Connect to SQLite database (creates it if it doesn't exist)
    conn = sqlite3.connect(db_name)
    cursor = conn.cursor()
    
    # Create a sample table
    cursor.execute('''
        CREATE TABLE IF NOT EXISTS employees (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            position TEXT NOT NULL,
            salary REAL,
            hire_date TEXT
        )
    ''')
    
    # Insert some sample data
    sample_data = [
        ('John Doe', 'Software Engineer', 75000.0, '2023-01-15'),
        ('Jane Smith', 'Data Scientist', 80000.0, '2023-02-20'),
        ('Robert Johnson', 'Project Manager', 90000.0, '2023-03-10')
    ]
    
    cursor.executemany('''
        INSERT INTO employees (name, position, salary, hire_date)
        VALUES (?, ?, ?, ?)
    ''', sample_data)
    
    # Commit changes and close connection
    conn.commit()
    conn.close()
    
    print(f"Database '{db_name}' created successfully with 'employees' table.")
    print(f"Sample data inserted into the table.")
    
    # Verify the data
    conn = sqlite3.connect(db_name)
    cursor = conn.cursor()
    
    cursor.execute("SELECT * FROM employees")
    rows = cursor.fetchall()
    
    print("\nContents of the 'employees' table:")
    for row in rows:
        print(row)
    
    conn.close()

if __name__ == "__main__":
    create_database_and_table()