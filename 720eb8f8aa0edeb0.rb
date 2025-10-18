# Ruby script to iterate through an array using blocks

elements = ['apple', 'banana', 'cherry', 'date', 'elderberry']

puts 'Iterating through array using each block:'
elements.each do |element|
  puts element
end

puts '
Using map to transform elements:'
capitalized = elements.map { |element| element.capitalize }
capitalized.each { |element| puts element }

puts '
Using select to filter elements:'
long_names = elements.select { |element| element.length > 5 }
long_names.each { |element| puts element }
