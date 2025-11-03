# R script to create a bar chart

# Sample data
categories <- c("Q1", "Q2", "Q3", "Q4")
revenue <- c(250000, 320000, 280000, 350000)

# Create bar chart
barplot(revenue, 
        names.arg = categories,
        main = "Quarterly Revenue",
        xlab = "Quarter",
        ylab = "Revenue (USD)",
        col = "mediumpurple",
        border = "purple")

# Optional: Add a horizontal line for average
# abline(h = mean(revenue), col = "red", lty = 2)
# legend("topright", legend = c("Average", "Revenue"), 
#        col = c("red", "mediumpurple"), lty = c(2, 1), pch = c(NA, 15))

# Optional: Save the plot to a file
# png("quarterly_revenue_chart.png")
# barplot(revenue, 
#         names.arg = categories,
#         main = "Quarterly Revenue",
#         xlab = "Quarter",
#         ylab = "Revenue (USD)",
#         col = "mediumpurple",
#         border = "purple")
# dev.off()