# R script to create a bar chart

# Create sample data
categories <- c("Product A", "Product B", "Product C", "Product D", "Product E")
values <- c(23, 45, 56, 78, 32)

# Create the bar chart
barplot(values, 
        names.arg = categories,
        main = "Sales by Product Category",
        xlab = "Product Categories",
        ylab = "Sales Values",
        col = "steelblue",
        border = "black",
        las = 2)  # Rotate x-axis labels if needed

# Optional: Save the plot to a file
# png("bar_chart.png", width = 800, height = 600)
# barplot(values, 
#         names.arg = categories,
#         main = "Sales by Product Category",
#         xlab = "Product Categories",
#         ylab = "Sales Values",
#         col = "steelblue",
#         border = "black",
#         las = 2)
# dev.off()

# Print confirmation
cat("Bar chart created successfully!\\n")