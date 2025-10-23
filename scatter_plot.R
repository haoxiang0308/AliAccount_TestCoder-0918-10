# R script to create a scatter plot and save it with a random filename

# Generate random data for the scatter plot
set.seed(Sys.time())  # Set seed based on current time for more randomness
n <- 100  # Number of data points
x <- rnorm(n)
y <- 2 * x + rnorm(n, sd = 0.5)  # y is related to x with some noise

# Generate a random filename
random_name <- paste0("scatter_plot_", sample(10000:99999, 1), ".png")

# Create the scatter plot
plot(x, y, 
     main = "Scatter Plot", 
     xlab = "X values", 
     ylab = "Y values",
     pch = 19,  # Solid circles
     col = rgb(0.2, 0.4, 0.8, 0.6))  # Semi-transparent blue points

# Add a trend line
abline(lm(y ~ x), col = "red", lwd = 2)

# Save the plot to a file with the random name
png(random_name, width = 800, height = 600)
plot(x, y, 
     main = "Scatter Plot", 
     xlab = "X values", 
     ylab = "Y values",
     pch = 19,
     col = rgb(0.2, 0.4, 0.8, 0.6))
abline(lm(y ~ x), col = "red", lwd = 2)
dev.off()

cat("Scatter plot saved as:", random_name, "\n")