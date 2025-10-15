#!/usr/bin/env ruby

# Create an example array
array = [1, 2, 3, 4, 5, 'hello', 'world', 10.5]

puts "Original array: #{array}"

puts "\nUsing .each block to iterate through array:"
array.each do |element|
  puts "Element: #{element}"
end

puts "\nUsing .each block with curly braces syntax:"
array.each { |element| puts "Item: #{element}" }

puts "\nUsing .map to transform elements with a block:"
squared_numbers = array.select { |item| item.is_a?(Numeric) }.map { |num| num * num }
puts "Squared numbers from array: #{squared_numbers}"

puts "\nUsing .select with a block to filter elements:"
strings_only = array.select { |element| element.is_a?(String) }
puts "String elements only: #{strings_only}"