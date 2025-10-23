# Load CSV file and print summary statistics
# Read the CSV file (assuming it's in the current working directory)
# Replace 'your_file.csv' with the actual filename
data <- read.csv("your_file.csv")

# Print the first few rows of the data
print("First 6 rows of the data:")
print(head(data))

# Print summary statistics
print("Summary statistics:")
print(summary(data))

# Print structure of the data
print("Structure of the data:")
print(str(data))