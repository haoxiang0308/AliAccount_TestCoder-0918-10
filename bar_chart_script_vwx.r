# R script to create a bar chart

# Sample data
months <- c("Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec")
sales <- c(12000, 14500, 13200, 15800, 17500, 18900, 21000, 19500, 16200, 14800, 13500, 17200)

# Create bar chart
barplot(sales, 
        names.arg = months,
        main = "Monthly Sales",
        xlab = "Month",
        ylab = "Sales ($)",
        col = "lightseagreen",
        border = "darkslategray")

# Optional: Add grid lines
# grid(nx = NULL, ny = NULL, col = "lightgray", lty = "dotted")

# Optional: Save the plot to a file
# png("monthly_sales_chart.png")
# barplot(sales, 
#         names.arg = months,
#         main = "Monthly Sales",
#         xlab = "Month",
#         ylab = "Sales ($)",
#         col = "lightseagreen",
#         border = "darkslategray")
# dev.off()