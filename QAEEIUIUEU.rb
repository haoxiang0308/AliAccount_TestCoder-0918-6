#!/usr/bin/env ruby

# Ruby script demonstrating the use of blocks to iterate through an array and print elements

# Define an array of elements
array = ["apple", "banana", "cherry", "date", "elderberry"]

puts "Using each block to iterate through array and print elements:"
array.each do |element|
  puts element
end

puts "\nUsing each block with a single-line syntax:"
array.each { |element| puts element }

puts "\nUsing each_with_index block to print elements with their index:"
array.each_with_index do |element, index|
  puts "#{index}: #{element}"
end

puts "\nUsing map block to transform and print elements:"
capitalized = array.map { |element| element.capitalize }
capitalized.each { |element| puts element }

puts "\nUsing select block to filter and print elements:"
long_names = array.select { |element| element.length > 5 }
puts "Elements with length > 5:"
long_names.each { |element| puts element }