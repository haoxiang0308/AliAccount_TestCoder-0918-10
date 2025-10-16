#!/usr/bin/env ruby

# Create an array of sample elements
array = [1, 2, 3, 4, 5, 'hello', 'world', 10.5]

puts "Using each block to iterate through array:"
array.each do |element|
  puts element
end

puts "\nUsing each_with_index block:"
array.each_with_index do |element, index|
  puts "Index #{index}: #{element}"
end

puts "\nUsing map block to transform elements:"
doubled_numbers = array.select { |item| item.is_a?(Numeric) }.map { |num| num * 2 }
puts "Doubled numbers: #{doubled_numbers}"

puts "\nUsing select block to filter elements:"
strings = array.select { |item| item.is_a?(String) }
puts "String elements: #{strings}"