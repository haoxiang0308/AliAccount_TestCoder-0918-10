# R script to create a bar chart

# Sample data
categories <- c("Books", "Electronics", "Clothing", "Home & Garden", "Sports")
revenue <- c(25000, 42000, 31000, 38000, 22000)

# Create bar chart with custom styling
bp <- barplot(revenue, 
              names.arg = categories,
              main = "Revenue by Category",
              xlab = "Category",
              ylab = "Revenue ($)",
              col = c("red", "blue", "green", "yellow", "purple"),
              border = "black",
              space = 0.2,
              las = 2)  # las = 2 rotates x-axis labels vertically

# Optional: Add value labels on top of bars
text(x = bp, y = revenue, labels = paste("$", revenue, sep = ""), pos = 3, cex = 0.8)

# Optional: Save the plot to a file
# png("revenue_by_category_chart.png", width = 800, height = 600)
# bp <- barplot(revenue, 
#               names.arg = categories,
#               main = "Revenue by Category",
#               xlab = "Category",
#               ylab = "Revenue ($)",
#               col = c("red", "blue", "green", "yellow", "purple"),
#               border = "black",
#               space = 0.2,
#               las = 2)
# text(x = bp, y = revenue, labels = paste("$", revenue, sep = ""), pos = 3, cex = 0.8)
# dev.off()