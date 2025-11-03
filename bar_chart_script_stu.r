# R script to create a bar chart

# Sample data
platforms <- c("iOS", "Android", "Web", "Windows", "macOS")
users <- c(45000, 52000, 38000, 22000, 18000)

# Create bar chart
barplot(users, 
        names.arg = platforms,
        main = "User Distribution by Platform",
        xlab = "Platform",
        ylab = "Number of Users",
        col = "orange",
        border = "darkorange")

# Optional: Create a horizontal bar chart instead
# barplot(users, 
#         names.arg = platforms,
#         main = "User Distribution by Platform",
#         xlab = "Number of Users",
#         ylab = "Platform",
#         col = "orange",
#         border = "darkorange",
#         horiz = TRUE)

# Optional: Save the plot to a file
# png("user_distribution_chart.png")
# barplot(users, 
#         names.arg = platforms,
#         main = "User Distribution by Platform",
#         xlab = "Platform",
#         ylab = "Number of Users",
#         col = "orange",
#         border = "darkorange")
# dev.off()