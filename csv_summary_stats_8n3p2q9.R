# R script to load a CSV file and print summary statistics

# Load the CSV file
# Note: Replace "your_file.csv" with the actual path to your CSV file
csv_data <- read.csv("your_file.csv")

# Print basic summary statistics
print("Summary Statistics:")
print(summary(csv_data))

# Print structure of the data
print("Data Structure:")
print(str(csv_data))

# Print first few rows
print("First 6 rows:")
print(head(csv_data))

# Additional statistics if the data contains numeric columns
print("Means of numeric columns:")
print(sapply(csv_data, function(x) if(is.numeric(x)) mean(x, na.rm = TRUE) else NA))

print("Standard deviations of numeric columns:")
print(sapply(csv_data, function(x) if(is.numeric(x)) sd(x, na.rm = TRUE) else NA))