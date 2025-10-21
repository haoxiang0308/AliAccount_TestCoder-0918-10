# Load CSV file and print summary statistics
# This script reads a CSV file and displays basic summary statistics

# Load the CSV file
# Note: You'll need to specify the correct path to your CSV file
csv_file <- read.csv("your_file.csv")

# Print the first few rows of the data
print("First 6 rows of the dataset:")
print(head(csv_file))

# Print summary statistics for each column
print("Summary statistics:")
print(summary(csv_file))

# Print structure of the dataset
print("Dataset structure:")
print(str(csv_file))

# Additional statistics for numeric columns
print("Means for numeric columns:")
numeric_cols <- sapply(csv_file, is.numeric)
means <- sapply(csv_file[numeric_cols], mean, na.rm = TRUE)
print(means)

print("Standard deviations for numeric columns:")
sds <- sapply(csv_file[numeric_cols], sd, na.rm = TRUE)
print(sds)