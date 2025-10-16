#!/usr/bin/env ruby

# Create an example array
array = [1, 2, 3, 4, 5, 'hello', 'world', 10]

# Use a block to iterate through the array and print each element
puts "Iterating through array using a block:"
array.each do |element|
  puts element
end

puts "\nUsing block with index:"
array.each_with_index do |element, index|
  puts "Index #{index}: #{element}"
end

# Alternative way using the {} syntax for blocks
puts "\nUsing alternative block syntax:"
array.each { |element| puts "Element: #{element}" }