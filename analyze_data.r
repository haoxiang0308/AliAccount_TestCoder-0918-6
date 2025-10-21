# R script to load a CSV file and print summary statistics

# Load the CSV file
# Note: Replace 'data.csv' with your actual file path
data <- read.csv("data.csv")

# Print basic summary statistics
print("Summary Statistics:")
print(summary(data))

# Print structure of the data
print("Data Structure:")
print(str(data))

# Print first few rows
print("First 6 rows:")
print(head(data))

# Print dimensions
print(paste("Data Dimensions:", nrow(data), "rows and", ncol(data), "columns"))

# If the dataset has numeric columns, print additional statistics
numeric_cols <- sapply(data, is.numeric)
if(any(numeric_cols)) {
  print("Additional statistics for numeric columns:")
  numeric_data <- data[, numeric_cols, drop=FALSE]
  print(paste("Mean values:", paste(round(colMeans(numeric_data, na.rm=TRUE), 2), collapse=", ")))
  print(paste("Standard deviations:", paste(round(apply(numeric_data, 2, sd, na.rm=TRUE), 2), collapse=", ")))
}