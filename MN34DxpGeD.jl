# Create a matrix
A = [1 2 3; 4 5 6; 7 8 9]

println("Original matrix A:")
display(A)

# Transpose the matrix
A_transpose = transpose(A)

println("\nTransposed matrix A':")
display(A_transpose)

# Alternative way to transpose using the ' operator
A_transpose_alt = A'

println("\nTransposed matrix A' (using ' operator):")
display(A_transpose_alt)