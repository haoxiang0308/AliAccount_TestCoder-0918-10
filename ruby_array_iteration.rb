#!/usr/bin/env ruby

# 创建一个示例数组
array = [1, 2, 3, 4, 5, 'hello', 'world', 10.5]

# 使用each块遍历数组并打印每个元素
puts "遍历数组元素："
array.each do |element|
  puts element
end

# 另一种使用块的方式 - 使用花括号语法
puts "\n使用花括号语法遍历："
array.each { |element| puts "元素: #{element}" }

# 使用each_with_index块遍历数组并打印元素及其索引
puts "\n遍历数组元素及其索引："
array.each_with_index do |element, index|
  puts "索引 #{index}: #{element}"
end