#!/usr/bin/env ruby

# Array of sample elements
elements = ["apple", "banana", "cherry", "date", "elderberry"]

puts "Using each block to iterate through array:"
elements.each do |element|
  puts element
end

puts "\nUsing each_with_index block:"
elements.each_with_index do |element, index|
  puts "#{index + 1}: #{element}"
end

puts "\nUsing map block to transform elements:"
capitalized = elements.map { |element| element.capitalize }
puts "Capitalized elements: #{capitalized.join(', ')}"

puts "\nUsing select block to filter elements:"
long_names = elements.select { |element| element.length > 5 }
puts "Elements with length > 5: #{long_names.join(', ')}"