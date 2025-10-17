# Ruby script to iterate through an array using a block and print elements

# Define an array
array = [1, 2, 3, 4, 5, "hello", "world", 3.14]

# Using each block to iterate and print elements
puts "Using 'each' block to iterate through array:"
array.each do |element|
  puts element
end

puts "\nUsing 'each' with a one-line block syntax:"
array.each { |element| puts element }

# Another example with a different array
puts "\nUsing another array with different data types:"
fruits = ["apple", "banana", "cherry", "date"]
fruits.each { |fruit| puts "Fruit: #{fruit}" }