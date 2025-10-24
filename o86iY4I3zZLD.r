# R script to load a CSV file and print summary statistics

# Load the CSV file
# Replace 'data.csv' with the path to your actual CSV file
csv_data <- read.csv("data.csv")

# Print basic summary statistics
print("Summary Statistics:")
print(summary(csv_data))

# Print structure of the data
print("Data Structure:")
print(str(csv_data))

# Print dimensions of the data
print(paste("Data Dimensions:", dim(csv_data)[1], "rows and", dim(csv_data)[2], "columns"))

# Print first few rows
print("First 6 rows:")
print(head(csv_data))

# If the dataset has numeric columns, print additional statistics
numeric_cols <- sapply(csv_data, is.numeric)
if(any(numeric_cols)) {
  print("Additional statistics for numeric columns:")
  numeric_data <- csv_data[numeric_cols]
  print(sapply(numeric_data, mean, na.rm = TRUE))
  print(sapply(numeric_data, sd, na.rm = TRUE))
}