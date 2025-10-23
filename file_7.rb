#!/usr/bin/env ruby

# Create an array of elements
array = ["apple", "banana", "cherry", "date", "elderberry"]

puts "Using each block to iterate through the array:"
array.each do |element|
  puts element
end

puts "\nUsing map block to transform and print elements:"
array.map { |element| puts "Fruit: #{element}" }

puts "\nUsing select block to filter and print elements with length > 5:"
long_fruits = array.select { |element| element.length > 5 }
long_fruits.each { |fruit| puts fruit }

puts "\nUsing a range with block to iterate through numbers:"
(1..5).each { |num| puts "Number: #{num}" }