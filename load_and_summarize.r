# Load a CSV file and print summary statistics
# Load the CSV file (assuming the file is named 'data.csv', but can be changed)
data <- read.csv("data.csv")

# Print the structure of the data
print("Data Structure:")
str(data)

# Print summary statistics
print("Summary Statistics:")
summary(data)

# Print the first few rows
print("First 6 rows:")
head(data)

# Print dimensions
print(paste("Dimensions:", dim(data)[1], "rows and", dim(data)[2], "columns"))