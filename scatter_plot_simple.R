# R script to create a scatter plot using base R and save it with a random filename

# Generate sample data
set.seed(123)  # For reproducible random numbers
n <- 100
x <- rnorm(n, mean = 50, sd = 15)
y <- 2 * x + rnorm(n, mean = 0, sd = 10)  # Linear relationship with some noise

# Create a random filename
random_name <- paste0("scatter_plot_", sample(1000:9999, 1), ".png")

# Create the scatter plot using base R
png(random_name, width = 800, height = 600)
plot(x, y, 
     main = "Scatter Plot", 
     xlab = "X Values", 
     ylab = "Y Values",
     pch = 19,  # solid circles
     col = rgb(0, 0, 1, alpha = 0.6))  # semi-transparent blue points
abline(lm(y ~ x), col = "red", lwd = 2)  # Add regression line
dev.off()

cat("Scatter plot saved as:", random_name, "\n")