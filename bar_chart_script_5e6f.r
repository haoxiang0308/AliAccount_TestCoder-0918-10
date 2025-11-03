# R script to create a bar chart

# Sample data
languages <- c("JavaScript", "Python", "Java", "TypeScript", "C#", "PHP", "C++", "C", "Shell", "Ruby")
popularity <- c(65.36, 48.07, 35.35, 25.89, 25.39, 20.87, 20.12, 17.12, 11.34, 8.86)  # Based on Stack Overflow survey data

# Create horizontal bar chart
bp <- barplot(popularity, 
              names.arg = languages,
              main = "Most Popular Programming Languages",
              xlab = "Popularity (%)",
              ylab = "Language",
              col = rainbow(length(languages)),  # Use rainbow colors for each bar
              border = "black",
              horiz = TRUE,  # Horizontal orientation
              las = 1)  # Horizontal y-axis labels

# Optional: Add percentage labels at the end of each bar
text(x = popularity, y = bp, labels = paste(popularity, "%", sep = ""), pos = 4, cex = 0.7)

# Optional: Highlight the most popular language
max_index <- which(popularity == max(popularity))
rect(0, bp[max_index] - 0.4, popularity[max_index], bp[max_index] + 0.4, 
     col = adjustcolor("gold", alpha.f = 0.3), border = NA)

# Optional: Save the plot to a file
# png("programming_languages_chart.png", width = 900, height = 700)
# bp <- barplot(popularity, 
#               names.arg = languages,
#               main = "Most Popular Programming Languages",
#               xlab = "Popularity (%)",
#               ylab = "Language",
#               col = rainbow(length(languages)),
#               border = "black",
#               horiz = TRUE,
#               las = 1)
# text(x = popularity, y = bp, labels = paste(popularity, "%", sep = ""), pos = 4, cex = 0.7)
# max_index <- which(popularity == max(popularity))
# rect(0, bp[max_index] - 0.4, popularity[max_index], bp[max_index] + 0.4, 
#      col = adjustcolor("gold", alpha.f = 0.3), border = NA)
# dev.off()