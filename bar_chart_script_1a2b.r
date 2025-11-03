# R script to create a bar chart

# Sample data
brands <- c("Brand A", "Brand B", "Brand C", "Brand D", "Brand E")
satisfaction <- c(85, 78, 92, 69, 88)  # Satisfaction scores out of 100

# Create bar chart
bp <- barplot(satisfaction, 
              names.arg = brands,
              main = "Customer Satisfaction by Brand",
              xlab = "Brand",
              ylab = "Satisfaction Score (%)",
              col = "mediumslateblue",
              border = "navy",
              ylim = c(0, 100))  # Set y-axis limit to 100 to show percentage scale

# Optional: Add percentage labels on top of bars
text(x = bp, y = satisfaction, labels = paste(satisfaction, "%", sep = ""), pos = 3, cex = 0.8)

# Optional: Add a reference line for industry average (e.g., 80%)
abline(h = 80, col = "red", lty = 2, lwd = 1.5)
legend("topright", legend = "Industry Average", col = "red", lty = 2)

# Optional: Save the plot to a file
# png("satisfaction_chart.png", width = 900, height = 600)
# bp <- barplot(satisfaction, 
#               names.arg = brands,
#               main = "Customer Satisfaction by Brand",
#               xlab = "Brand",
#               ylab = "Satisfaction Score (%)",
#               col = "mediumslateblue",
#               border = "navy",
#               ylim = c(0, 100))
# text(x = bp, y = satisfaction, labels = paste(satisfaction, "%", sep = ""), pos = 3, cex = 0.8)
# abline(h = 80, col = "red", lty = 2, lwd = 1.5)
# legend("topright", legend = "Industry Average", col = "red", lty = 2)
# dev.off()