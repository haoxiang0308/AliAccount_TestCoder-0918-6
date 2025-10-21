# Load a CSV file and print summary statistics

# Load the CSV file
# Replace "data.csv" with your actual file path
data <- read.csv("data.csv")

# Print the first few rows of the dataset
print("First 6 rows of the dataset:")
print(head(data))

# Print summary statistics for each column
print("Summary statistics:")
print(summary(data))

# Print dimensions of the dataset
print(paste("Dataset dimensions:", nrow(data), "rows and", ncol(data), "columns"))

# Print column names
print("Column names:")
print(colnames(data))