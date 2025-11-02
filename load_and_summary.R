# Load a CSV file and print summary statistics

# Specify the path to your CSV file
csv_file_path <- "your_file.csv"  # Change this to your actual file path

# Load the CSV file into a data frame
data <- read.csv(csv_file_path)

# Print summary statistics
print("Summary Statistics:")
print(summary(data))