# R script to load a CSV file and print summary statistics

# Load the CSV file
# Note: Replace 'your_file.csv' with the actual path to your CSV file
csv_file <- read.csv("your_file.csv")

# Print basic information about the dataset
cat("Dataset dimensions:", dim(csv_file), "\n")
cat("Column names:", names(csv_file), "\n\n")

# Print summary statistics
cat("Summary statistics:\n")
print(summary(csv_file))

# Print structure of the dataset
cat("\nDataset structure:\n")
str(csv_file)

# Additional statistics for numeric columns
numeric_cols <- sapply(csv_file, is.numeric)
if(any(numeric_cols)) {
  cat("\nAdditional statistics for numeric columns:\n")
  numeric_data <- csv_file[numeric_cols]
  print(sapply(numeric_data, mean, na.rm = TRUE))
  print(sapply(numeric_data, sd, na.rm = TRUE))
}