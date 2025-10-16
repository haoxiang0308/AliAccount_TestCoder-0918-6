# Ruby script to iterate through an array using blocks and print elements

# Define an array
arr = [1, 2, 3, 4, 5, 'hello', 'world', 10]

# Using each block to iterate and print elements
puts "Using each block:"
arr.each do |element|
  puts element
end

puts "\nUsing each block with index:"
arr.each_with_index do |element, index|
  puts "Index: #{index}, Element: #{element}"
end

puts "\nUsing map block to transform and print:"
squared = arr.select { |item| item.is_a?(Numeric) }.map { |num| num ** 2 }
puts "Squared numbers: #{squared}"

# Using select block to filter and print
puts "\nUsing select block to filter strings:"
strings = arr.select { |item| item.is_a?(String) }
puts "Strings in array: #{strings}"