#!/usr/bin/env ruby

# Create an example array
fruits = ['apple', 'banana', 'orange', 'grape', 'kiwi']

# Use a block to iterate through the array and print each element
puts "Iterating through array using a block:"
fruits.each do |fruit|
  puts fruit
end

# Using each_with_index to show both index and value
puts "\nUsing block with index:"
fruits.each_with_index do |fruit, index|
  puts "Index #{index}: #{fruit}"
end

# Alternative way using the {} syntax for blocks
puts "\nUsing alternative block syntax:"
numbers = [10, 20, 30, 40, 50]
numbers.each { |num| puts "Number: #{num}" }