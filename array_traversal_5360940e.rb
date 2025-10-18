#!/usr/bin/env ruby

# 创建一个示例数组
fruits = ["apple", "banana", "cherry", "date", "elderberry"]

puts "使用 each 块遍历数组并打印元素："
fruits.each do |fruit|
  puts fruit
end

puts "\n使用 each_with_index 块遍历数组并打印元素及索引："
fruits.each_with_index do |fruit, index|
  puts "#{index}: #{fruit}"
end

puts "\n使用 times 块遍历数组索引并打印元素："
fruits.length.times do |i|
  puts fruits[i]
end

puts "\n使用 map 块转换数组元素（同时打印）："
result = fruits.map do |fruit|
  puts "Processing: #{fruit}"
  fruit.upcase
end

puts "\n转换后的数组：#{result}"