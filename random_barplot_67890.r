# R script to create a bar chart with random data
# Generate sample data
set.seed(123)  # for reproducible random results
categories <- c("Product A", "Product B", "Product C", "Product D", "Product E")
values <- sample(10:100, 5)  # Random values between 10 and 100

# Create bar chart
barplot(values, 
        names.arg = categories,
        main = "Random Data Bar Chart",
        xlab = "Products",
        ylab = "Sales",
        col = rainbow(length(categories)),  # Different colors for each bar
        border = "black")

# Print the data used
print("Categories:")
print(categories)
print("Values:")
print(values)