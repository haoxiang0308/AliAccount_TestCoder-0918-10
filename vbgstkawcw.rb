#!/usr/bin/env ruby

# Ruby script to demonstrate using blocks to iterate through an array and print elements

# Define an array of elements
array = ["apple", "banana", "cherry", "date", "elderberry", "fig", "grape"]

puts "Original array: #{array}"

puts "\nUsing each block to iterate through array and print elements:"
array.each do |element|
  puts element
end

puts "\nUsing each_with_index block to iterate with index:"
array.each_with_index do |element, index|
  puts "#{index + 1}. #{element}"
end

puts "\nUsing map block to transform and print elements:"
transformed = array.map { |element| element.upcase }
puts "Transformed array: #{transformed}"

puts "\nUsing select block to filter and print elements:"
long_elements = array.select { |element| element.length > 5 }
puts "Elements with length > 5: #{long_elements}"

puts "\nUsing a block with a numeric array:"
numbers = [1, 2, 3, 4, 5]
puts "Numbers array: #{numbers}"

puts "Squared numbers:"
numbers.map { |num| num * num }.each { |result| puts result }