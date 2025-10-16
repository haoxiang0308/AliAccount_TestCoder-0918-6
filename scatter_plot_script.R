# R script to create a scatter plot and save it with a random filename

# Generate sample data
set.seed(123)  # For reproducible results
x <- rnorm(100)
y <- 2*x + rnorm(100, sd=0.5)

# Create a random filename
random_string <- paste(sample(c(letters, LETTERS, 0:9), 12, replace=TRUE), collapse="")
filename <- paste0("scatter_plot_", random_string, ".png")

# Create the scatter plot
png(filename, width=800, height=600)
plot(x, y, 
     main="Scatter Plot", 
     xlab="X Values", 
     ylab="Y Values", 
     pch=19, 
     col="blue",
     cex=0.8)
abline(lm(y~x), col="red", lwd=2)  # Add regression line
dev.off()

cat("Scatter plot saved as:", filename, "\n")