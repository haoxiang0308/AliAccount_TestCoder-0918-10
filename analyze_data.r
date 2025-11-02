# Load CSV file and print summary statistics
# Read the CSV file
data <- read.csv("data.csv")

# Print summary statistics
print("Summary Statistics:")
print(summary(data))

# Additional statistics
print("Structure of the data:")
str(data)

print("First few rows:")
head(data)