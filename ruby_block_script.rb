#!/usr/bin/env ruby

# Define an array of elements
elements = ['apple', 'banana', 'cherry', 'date', 'elderberry']

puts "Iterating through array using a block:"
elements.each do |element|
  puts element
end

puts "\nUsing map to transform elements:"
transformed = elements.map { |element| element.upcase }
puts transformed

puts "\nUsing select to filter elements:"
filtered = elements.select { |element| element.length > 5 }
puts filtered