# R script to create and save a bar plot

# Create sample data
categories <- c("A", "B", "C", "D", "E")
values <- c(23, 45, 56, 78, 32)

# Create the bar plot
barplot(values, 
        names.arg = categories,
        main = "Sample Bar Plot",
        xlab = "Categories",
        ylab = "Values",
        col = "lightblue",
        border = "black")

# Optional: Save the plot to a file
# png("barplot.png", width = 800, height = 600)
# barplot(values, 
#         names.arg = categories,
#         main = "Sample Bar Plot",
#         xlab = "Categories",
#         ylab = "Values",
#         col = "lightblue",
#         border = "black")
# dev.off()

# Print data summary
print("Data summary:")
print(data.frame(Category = categories, Value = values))