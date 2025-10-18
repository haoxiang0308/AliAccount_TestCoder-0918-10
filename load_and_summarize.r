# Load CSV file and print summary statistics
# Read the CSV file (assuming it's in the current directory)
# Replace 'data.csv' with the actual path to your CSV file
df <- read.csv("data.csv")

# Print the first few rows of the data
print("First 6 rows of the data:")
print(head(df))

# Print summary statistics
print("Summary statistics:")
print(summary(df))

# Print structure of the data
print("Data structure:")
print(str(df))