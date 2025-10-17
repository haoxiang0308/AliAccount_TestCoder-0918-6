import random
import string

# Generate a random filename with .rb extension
random_name = f"array_iteration_{random.randint(1000, 9999)}.rb"

# Ruby code that uses blocks to iterate through arrays and print elements
ruby_code = '''# Array iteration using blocks
array = [1, 2, 3, 4, 5, "hello", "world", 3.14]

# Using each block to iterate and print elements
puts "Using 'each' block to iterate through array:"
array.each do |element|
  puts element
end

puts "\\nUsing 'each' with a one-line block syntax:"
array.each { |element| puts element }

# Another example with a different array
puts "\\nUsing another array with different data types:"
fruits = ["apple", "banana", "cherry", "date"]
fruits.each { |fruit| puts "Fruit: \\#{fruit}" }
'''

# Write the code to the randomly named file
with open(random_name, "w") as file:
    file.write(ruby_code)

print(f"Created file: {random_name}")
print("The file contains code that uses Ruby blocks to iterate through arrays and print elements.")