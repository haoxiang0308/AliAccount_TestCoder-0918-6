#!/usr/bin/env ruby

# Create an array of elements
fruits = ["apple", "banana", "cherry", "date", "elderberry"]

puts "Using each block to iterate through array:"
fruits.each do |fruit|
  puts fruit
end

puts "\nUsing each_with_index block:"
fruits.each_with_index do |fruit, index|
  puts "#{index}: #{fruit}"
end

puts "\nUsing map block to transform elements:"
capitalized = fruits.map do |fruit|
  fruit.capitalize
end
puts capitalized.join(", ")

puts "\nUsing select block to filter elements:"
long_names = fruits.select do |fruit|
  fruit.length > 5
end
puts "Elements with length > 5: #{long_names.join(", ")}"

puts "\nUsing collect block (same as map):"
reversed = fruits.collect do |fruit|
  fruit.reverse
end
puts reversed.join(", ")

puts "\nUsing reject block to exclude elements:"
short_names = fruits.reject do |fruit|
  fruit.length > 5
end
puts "Elements with length <= 5: #{short_names.join(", ")}"