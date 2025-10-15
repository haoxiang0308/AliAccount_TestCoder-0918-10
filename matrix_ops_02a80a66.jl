# Julia script to create a matrix and perform transpose operation

# Create a sample matrix
matrix = [1 2 3; 4 5 6; 7 8 9]

println("Original matrix:")
display(matrix)
println()

# Perform transpose operation
transposed_matrix = transpose(matrix)

println("Transposed matrix:")
display(transposed_matrix)
println()

# Another example with a non-square matrix
matrix2 = [1 2 3 4; 5 6 7 8]

println("Second original matrix:")
display(matrix2)
println()

transposed_matrix2 = matrix2'

println("Transposed second matrix (using ' operator):")
display(transposed_matrix2)