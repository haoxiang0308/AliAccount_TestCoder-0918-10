# R script to create a bar chart

# Sample data
fruits <- c("Apples", "Bananas", "Oranges", "Grapes", "Strawberries")
quantities <- c(120, 95, 80, 65, 70)

# Create bar chart
barplot(quantities, 
        names.arg = fruits,
        main = "Fruit Sales",
        xlab = "Fruit Type",
        ylab = "Quantity Sold",
        col = "yellowgreen",
        border = "darkgreen")

# Optional: Add value labels on top of bars
# text(x = barplot(quantities, names.arg = fruits, main = "Fruit Sales", 
#        xlab = "Fruit Type", ylab = "Quantity Sold", col = "yellowgreen", 
#        border = "darkgreen"), y = quantities, labels = quantities, pos = 3)

# Optional: Save the plot to a file
# png("fruit_sales_chart.png")
# barplot(quantities, 
#         names.arg = fruits,
#         main = "Fruit Sales",
#         xlab = "Fruit Type",
#         ylab = "Quantity Sold",
#         col = "yellowgreen",
#         border = "darkgreen")
# dev.off()