# Script to create a scatter plot and save it with a random filename

# Generate random data
set.seed(42)  # For reproducible random results
x <- rnorm(100)
y <- rnorm(100)

# Create a random filename in the current working directory
random_filename <- paste0("scatter_plot_", format(Sys.time(), "%Y%m%d_%H%M%S"), "_", sample(1000:9999, 1), ".png")

# Open a PNG graphics device with the random filename
png(random_filename, width = 800, height = 600)

# Create the scatter plot
plot(x, y, main = "Scatter Plot", xlab = "X-axis", ylab = "Y-axis", pch = 19, col = "blue")

# Close the graphics device to save the file
dev.off()

cat("Scatter plot saved to:", random_filename, "\n")