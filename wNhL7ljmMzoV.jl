# 创建一个矩阵并进行转置操作的Julia程序

# 创建一个3x3的矩阵
matrix = [1 2 3; 4 5 6; 7 8 9]

println("原始矩阵:")
display(matrix)
println()

# 进行转置操作
transposed_matrix = transpose(matrix)

println("转置后的矩阵:")
display(transposed_matrix)
println()

# 也可以使用 ' 运算符进行转置
transposed_matrix_alt = matrix'

println("使用 ' 运算符转置后的矩阵:")
display(transposed_matrix_alt)
println()

# 创建一个随机矩阵并转置
random_matrix = rand(3, 4)
println("随机矩阵 (3x4):")
display(random_matrix)
println()

random_transposed = random_matrix'
println("转置后的随机矩阵 (4x3):")
display(random_transposed)
println()