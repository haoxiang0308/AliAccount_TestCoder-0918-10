import os
import random
import string
from configparser import ConfigParser

def generate_random_filename(extension=".ini"):
    """Generate a random filename with the specified extension."""
    letters = string.ascii_lowercase + string.digits
    random_string = ''.join(random.choice(letters) for i in range(10))
    return f"{random_string}{extension}"

def create_database_ini():
    """Create an INI file with database settings."""
    config = ConfigParser()
    
    config['database'] = {
        'host': 'localhost',
        'port': '5432',
        'username': 'dbuser',
        'password': 'secret123',
        'database_name': 'myapp_db',
        'connection_timeout': '30',
        'pool_size': '10',
        'ssl_enabled': 'true'
    }
    
    # Generate a random filename
    random_filename = generate_random_filename(".ini")
    filepath = os.path.join("/workspace", random_filename)
    
    # Write the configuration to the file
    with open(filepath, 'w') as configfile:
        config.write(configfile)
    
    print(f"Database configuration saved to: {filepath}")
    return filepath

if __name__ == "__main__":
    create_database_ini()