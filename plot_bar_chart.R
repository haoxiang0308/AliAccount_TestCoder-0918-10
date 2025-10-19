# Create sample data
data <- data.frame(
  category = c("A", "B", "C", "D"),
  values = c(10, 15, 7, 12)
)

# Create bar plot
png("bar_chart.png", width = 600, height = 400)
barplot(data$values,
        names.arg = data$category,
        main = "Sample Bar Chart",
        xlab = "Category",
        ylab = "Values",
        col = "lightblue",
        border = "black")
dev.off()

# Alternative using ggplot2
library(ggplot2)

# Create the plot
p <- ggplot(data, aes(x = category, y = values)) +
  geom_bar(stat = "identity", fill = "lightblue", color = "black") +
  labs(title = "Sample Bar Chart",
       x = "Category",
       y = "Values") +
  theme_minimal()

# Save the ggplot
ggsave("bar_chart_ggplot.png", plot = p, width = 6, height = 4)

# Display the basic plot in console as well
barplot(data$values,
        names.arg = data$category,
        main = "Sample Bar Chart",
        xlab = "Category",
        ylab = "Values",
        col = "lightblue",
        border = "black")