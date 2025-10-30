# Load a CSV file and print summary statistics
# Read the CSV file (assuming it's in the current working directory)
# Replace 'data.csv' with the actual filename you want to load
data <- read.csv("data.csv")

# Print the structure of the data
str(data)

# Print summary statistics
summary(data)

# Print first few rows
head(data)

# Print dimensions
print(paste("Dataset dimensions:", dim(data)[1], "rows and", dim(data)[2], "columns"))