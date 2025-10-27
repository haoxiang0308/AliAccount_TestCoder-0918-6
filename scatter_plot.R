# R script to create a scatter plot and save it with a random filename

# Generate some sample data
set.seed(123)  # For reproducible random results
x <- rnorm(100)
y <- 2*x + rnorm(100, sd=0.5)  # y is related to x with some noise

# Create a random filename
random_name <- paste0("scatter_plot_", sample(1000:9999, 1), ".png")

# Create the scatter plot
png(random_name, width=800, height=600)  # Save as PNG with random name
plot(x, y, 
     main="Scatter Plot Example", 
     xlab="X values", 
     ylab="Y values",
     pch=19,  # Solid circles
     col="blue",
     cex=0.8)  # Size of points

# Add a trend line
abline(lm(y~x), col="red", lwd=2)

dev.off()  # Close the graphics device

cat("Scatter plot saved as:", random_name, "\n")