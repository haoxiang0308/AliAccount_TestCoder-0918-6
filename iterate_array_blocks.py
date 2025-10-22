#!/usr/bin/env python3

# Create an array (list) of elements
array = ["apple", "banana", "cherry", "date", "elderberry"]

print("Using for loop to iterate through array:")
for element in array:
    print(element)

print("\nUsing enumerate to get index and element:")
for index, element in enumerate(array):
    print(f"{index}: {element}")

print("\nUsing list comprehension to transform elements:")
capitalized = [element.capitalize() for element in array]
print(", ".join(capitalized))

print("\nUsing filter to select elements with length > 5:")
long_names = [element for element in array if len(element) > 5]
print(f"Elements with length > 5: {', '.join(long_names)}")

print("\nUsing lambda functions with map and filter:")
# Using map with lambda to transform
capitalized_with_map = list(map(lambda x: x.capitalize(), array))
print(f"Using map with lambda: {', '.join(capitalized_with_map)}")

# Using filter with lambda to select elements
long_names_with_filter = list(filter(lambda x: len(x) > 5, array))
print(f"Using filter with lambda: {', '.join(long_names_with_filter)}")