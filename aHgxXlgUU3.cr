# This is a simple Crystal program that demonstrates using the Shard package manager
# To run this program:
# 1. Install dependencies with: shards install
# 2. Run the program with: crystal run src/main.cr
# Or build and run: crystal build src/main.cr -o crystal_program && ./crystal_program

puts "Hello, Crystal with Shards!"
puts "This program demonstrates how to use the Shard package manager."

# Example of how you would require a shard once added to shard.yml
# require "dependency_name"

# You can add more code here to demonstrate functionality
# For example, using JSON which is built-in to Crystal:
json_example = {"name" => "Crystal", "version" => "1.0.0", "package_manager" => "Shards"}
puts "Example JSON output: #{json_example.to_json}"

puts "Shards (Crystal's package manager) allows you to manage dependencies easily."
puts "Add dependencies to shard.yml and run 'shards install' to install them."