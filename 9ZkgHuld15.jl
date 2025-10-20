# 创建一个3x3的矩阵
matrix = [1 2 3; 4 5 6; 7 8 9]

println("原始矩阵:")
println(matrix)

# 执行转置操作
transposed_matrix = transpose(matrix)

println("\n转置后的矩阵:")
println(transposed_matrix)

# 也可以使用 ' 来执行转置 (这是Julia中的快捷方式)
transposed_matrix_alt = matrix'

println("\n使用'操作符转置后的矩阵:")
println(transposed_matrix_alt)