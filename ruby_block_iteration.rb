#!/usr/bin/env ruby

# Define an array of elements
array = [1, 2, 3, 4, 5, 'hello', 'world', 10.5]

# Using each block to iterate through the array and print elements
puts "Iterating through array using block:"
array.each do |element|
  puts element
end

puts "\nUsing another syntax for block:"
# Alternative syntax for block
array.each { |element| puts "Element: #{element}" }