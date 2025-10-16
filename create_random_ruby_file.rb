#!/usr/bin/env ruby

# Generate a random name for the Ruby file
def generate_random_name
  chars = ('a'..'z').to_a + ('A'..'Z').to_a + ('0'..'9').to_a
  name = ''
  10.times { name << chars.sample }
  name + '.rb'
end

# Ruby code that uses blocks to iterate through an array and print elements
ruby_code = <<-'RUBY'
#!/usr/bin/env ruby

# Create an example array
array = [1, 2, 3, 4, 5, 'hello', 'world', 10.5]

# Using each block to iterate through the array and print elements
puts "Using each block:"
array.each do |element|
  puts element
end

puts "\nUsing each_with_index block:"
array.each_with_index do |element, index|
  puts "Index #{index}: #{element}"
end

puts "\nUsing map block:"
doubled_numbers = array.select { |item| item.is_a?(Numeric) }.map { |num| num * 2 }
puts "Doubled numbers: #{doubled_numbers}"

puts "\nUsing select block:"
strings = array.select { |item| item.is_a?(String) }
puts "String elements: #{strings}"
RUBY

# Generate random filename
random_filename = generate_random_name

# Write the code to the randomly named file
File.write(random_filename, ruby_code)

puts "Ruby code saved to: #{random_filename}"