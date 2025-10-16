# Script to create a scatter plot and save it with a random filename

# Generate random data
set.seed(Sys.time())  # For reproducible random results per run
x <- rnorm(100)
y <- rnorm(100)

# Generate random filename
random_number <- sample(1000:9999, 1)
filename <- paste0("plot_", random_number, ".png")

# Create the scatter plot
png(filename)
plot(x, y, main="Scatter Plot", xlab="X", ylab="Y", pch=19, col="blue")
dev.off()

cat("Scatter plot saved to:", filename, "\n")