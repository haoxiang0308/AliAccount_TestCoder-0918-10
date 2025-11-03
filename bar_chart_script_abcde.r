# R script to create a bar chart

# Sample data
categories <- c("Product A", "Product B", "Product C", "Product D", "Product E")
values <- c(30, 65, 42, 80, 25)

# Create bar chart
barplot(values, 
        names.arg = categories,
        main = "Sales by Product",
        xlab = "Products",
        ylab = "Sales (in thousands)",
        col = "steelblue",
        border = "black")

# Optional: Save the plot to a file
# png("sales_chart.png")
# barplot(values, 
#         names.arg = categories,
#         main = "Sales by Product",
#         xlab = "Products",
#         ylab = "Sales (in thousands)",
#         col = "steelblue",
#         border = "black")
# dev.off()