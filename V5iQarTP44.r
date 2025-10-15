# Load a CSV file and print summary statistics
# Load the CSV file
data <- read.csv("data.csv")

# Print the first few rows of the dataset
print("First 6 rows of the dataset:")
print(head(data))

# Print summary statistics
print("Summary statistics:")
print(summary(data))

# Print structure of the dataset
print("Structure of the dataset:")
print(str(data))

# Print dimensions of the dataset
print(paste("Dataset dimensions:", nrow(data), "rows and", ncol(data), "columns"))