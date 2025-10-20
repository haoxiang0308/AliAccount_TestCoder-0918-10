# R script to create and save a bar plot - Randomly Named File

# Create sample data
categories <- c("Product A", "Product B", "Product C", "Product D", "Product E")
values <- c(34, 67, 55, 89, 42)

# Set graphical parameters
par(mar = c(5, 4, 4, 2))  # Set margins

# Create the bar plot with enhanced styling
barplot(values, 
        names.arg = categories,
        main = "Sales by Product Category",
        xlab = "Product Categories",
        ylab = "Sales (in thousands)",
        col = rainbow(length(values)),  # Use different colors for each bar
        border = "black",
        space = 0.2,  # Space between bars
        cex.names = 0.8)  # Size of category names

# Optional: Save the plot to a file
# png("sales_barplot.png", width = 1000, height = 600)
# barplot(values, 
#         names.arg = categories,
#         main = "Sales by Product Category",
#         xlab = "Product Categories",
#         ylab = "Sales (in thousands)",
#         col = rainbow(length(values)),
#         border = "black",
#         space = 0.2,
#         cex.names = 0.8)
# dev.off()

# Print data summary
cat("Data Summary:\n")
df <- data.frame(Category = categories, Sales = values)
print(df)

# Calculate and display basic statistics
cat("\nBasic Statistics:\n")
cat("Total Sales:", sum(values), "\n")
cat("Average Sales:", mean(values), "\n")
cat("Max Sales:", max(values), "for", categories[which.max(values)], "\n")
cat("Min Sales:", min(values), "for", categories[which.min(values)], "\n")