# Ruby script to iterate through an array using blocks and print elements

# Define an array of sample elements
array = ["apple", "banana", "cherry", "date", "elderberry"]

# Method 1: Using .each block to iterate and print elements
puts "Using .each block:"
array.each do |element|
  puts element
end

puts "\nUsing .each with a different syntax:"
array.each { |element| puts element }

# Method 2: Using .each_with_index to get both index and element
puts "\nUsing .each_with_index:"
array.each_with_index do |element, index|
  puts "#{index}: #{element}"
end

# Method 3: Using a custom array to demonstrate more block usage
numbers = [1, 2, 3, 4, 5]

puts "\nUsing blocks with numbers:"
numbers.each { |num| puts "Number: #{num}" }

# Using map to transform elements
squared = numbers.map { |num| num * num }
puts "\nSquared numbers: #{squared}"

# Using select to filter elements
even_numbers = numbers.select { |num| num.even? }
puts "\nEven numbers: #{even_numbers}"
