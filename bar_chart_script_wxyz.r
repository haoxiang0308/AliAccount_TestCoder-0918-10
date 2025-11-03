# R script to create a bar chart

# Sample data
months <- c("Jan", "Feb", "Mar", "Apr", "May", "Jun")
rainfall <- c(78, 65, 45, 30, 22, 15)

# Create bar chart
barplot(rainfall, 
        names.arg = months,
        main = "Monthly Rainfall",
        xlab = "Month",
        ylab = "Rainfall (mm)",
        col = "skyblue",
        border = "darkblue")

# Optional: Save the plot to a file
# png("rainfall_chart.png")
# barplot(rainfall, 
#         names.arg = months,
#         main = "Monthly Rainfall",
#         xlab = "Month",
#         ylab = "Rainfall (mm)",
#         col = "skyblue",
#         border = "darkblue")
# dev.off()