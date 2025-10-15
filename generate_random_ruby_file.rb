#!/usr/bin/env ruby

# Generate a random filename
def generate_random_filename
  chars = ('a'..'z').to_a + ('A'..'Z').to_a + ('0'..'9').to_a
  random_name = (0...10).map { chars[rand(chars.length)] }.join
  "#{random_name}.rb"
end

# Create the content for the random file
content = <<~RUBY
  #!/usr/bin/env ruby

  # Array with various data types
  fruits = ['apple', 'banana', 'cherry', 'date', 'elderberry']

  puts "Iterating through fruits array using blocks:"

  # Using each with a block
  fruits.each do |fruit|
    puts "Fruit: \#{fruit}"
  end

  # Using each with block shorthand syntax
  numbers = [1, 2, 3, 4, 5]
  puts "\\nNumbers multiplied by 2:"
  numbers.each { |num| puts num * 2 }

  # Using map with a block to transform
  uppercase_fruits = fruits.map { |fruit| fruit.upcase }
  puts "\\nUppercase fruits: \#{uppercase_fruits}"

  # Using select with a block to filter
  long_name_fruits = fruits.select { |fruit| fruit.length > 5 }
  puts "\\nFruits with names longer than 5 characters: \#{long_name_fruits}"
RUBY

# Generate random filename and write content
random_filename = generate_random_filename
File.write(random_filename, content)

puts "Created file: #{random_filename}"