import pandas as pd
import random
import string
import os

def create_sample_dataframe():
    """Create a sample DataFrame for demonstration."""
    data = {
        'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eva', 'Frank', 'Grace', 'Henry'],
        'Age': [25, 32, 18, 47, 22, 38, 31, 29],
        'City': ['New York', 'London', 'Paris', 'Tokyo', 'New York', 'London', 'Paris', 'Berlin'],
        'Salary': [50000, 60000, 45000, 80000, 52000, 70000, 58000, 65000]
    }
    return pd.DataFrame(data)

def filter_dataframe(df):
    """Filter the DataFrame based on some criteria."""
    # Filter for people older than 25 and salary greater than 55000
    filtered_df = df[(df['Age'] > 25) & (df['Salary'] > 55000)]
    return filtered_df

def generate_random_filename(extension='.py'):
    """Generate a random filename with the specified extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{extension}"

def main():
    # Create sample DataFrame
    original_df = create_sample_dataframe()
    print("Original DataFrame:")
    print(original_df)
    print("\n" + "="*50 + "\n")
    
    # Filter the DataFrame
    filtered_df = filter_dataframe(original_df)
    print("Filtered DataFrame (Age > 25 and Salary > 55000):")
    print(filtered_df)
    print("\n" + "="*50 + "\n")
    
    # Generate a random filename
    random_filename = generate_random_filename()
    print(f"Saving filtered DataFrame code to: {random_filename}")
    
    # Create the content to save
    script_content = f'''import pandas as pd

# This script was randomly generated
# Filtered DataFrame with Age > 25 and Salary > 55000

data = {{
    'Name': {filtered_df['Name'].tolist()!r},
    'Age': {filtered_df['Age'].tolist()!r},
    'City': {filtered_df['City'].tolist()!r},
    'Salary': {filtered_df['Salary'].tolist()!r}
}}

filtered_df = pd.DataFrame(data)
print("Filtered DataFrame:")
print(filtered_df)
'''
    
    # Write the content to the randomly named file
    with open(random_filename, 'w') as file:
        file.write(script_content)
    
    print(f"Successfully saved filtered DataFrame to {random_filename}")
    
    # Verify the file was created
    if os.path.exists(random_filename):
        print(f"\nFile {random_filename} successfully created!")
        print("File content preview:")
        print("-" * 30)
        with open(random_filename, 'r') as file:
            print(file.read())

if __name__ == "__main__":
    main()