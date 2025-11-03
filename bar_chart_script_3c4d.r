# R script to create a bar chart

# Sample data
activities <- c("Running", "Cycling", "Swimming", "Yoga", "Weight Training", "Walking")
calories_burned <- c(600, 450, 500, 200, 350, 250)  # Average calories burned per hour

# Create bar chart
bp <- barplot(calories_burned, 
              names.arg = activities,
              main = "Calories Burned Per Hour by Activity",
              xlab = "Activity",
              ylab = "Calories Burned",
              col = "firebrick",
              border = "darkred",
              width = 0.7,
              space = 0.5)

# Optional: Add calorie labels on top of bars
text(x = bp, y = calories_burned, labels = calories_burned, pos = 3, cex = 0.8)

# Optional: Highlight the highest value bar
max_index <- which(calories_burned == max(calories_burned))
rect(bp[max_index] - 0.35, 0, bp[max_index] + 0.35, calories_burned[max_index], 
     border = "gold", lwd = 3)

# Optional: Add a horizontal line for average calories burned
abline(h = mean(calories_burned), col = "blue", lty = 2)
legend("topright", legend = c("Average", "Highest"), col = c("blue", "gold"), lty = c(2, 1), lwd = c(1, 3))

# Optional: Save the plot to a file
# png("calories_chart.png", width = 1000, height = 700)
# bp <- barplot(calories_burned, 
#               names.arg = activities,
#               main = "Calories Burned Per Hour by Activity",
#               xlab = "Activity",
#               ylab = "Calories Burned",
#               col = "firebrick",
#               border = "darkred",
#               width = 0.7,
#               space = 0.5)
# text(x = bp, y = calories_burned, labels = calories_burned, pos = 3, cex = 0.8)
# max_index <- which(calories_burned == max(calories_burned))
# rect(bp[max_index] - 0.35, 0, bp[max_index] + 0.35, calories_burned[max_index], 
#      border = "gold", lwd = 3)
# abline(h = mean(calories_burned), col = "blue", lty = 2)
# legend("topright", legend = c("Average", "Highest"), col = c("blue", "gold"), lty = c(2, 1), lwd = c(1, 3))
# dev.off()