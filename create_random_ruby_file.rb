# Ruby script that creates a randomly named .rb file with array iteration code

# Generate a random filename with .rb extension
random_name = "array_iteration_#{rand(1000..9999)}.rb"

# Ruby code that uses blocks to iterate through arrays and print elements
ruby_code = <<~CODE
  # Array iteration using blocks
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
CODE

# Write the code to the randomly named file
File.open(random_name, "w") do |file|
  file.write(ruby_code)
end

puts "Created file: #{random_name}"
puts "The file contains code that uses Ruby blocks to iterate through arrays and print elements."