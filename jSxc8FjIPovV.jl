"""
    solve_quadratic(a, b, c)

Solves the quadratic equation ax^2 + bx + c = 0
Returns the solutions as a tuple (x1, x2).
If the discriminant is negative, returns complex solutions.
"""
function solve_quadratic(a, b, c)
    # Calculate the discriminant
    discriminant = b^2 - 4*a*c
    
    # Calculate the two solutions using the quadratic formula
    if discriminant >= 0
        # Real solutions
        sqrt_discriminant = sqrt(discriminant)
        x1 = (-b + sqrt_discriminant) / (2*a)
        x2 = (-b - sqrt_discriminant) / (2*a)
    else
        # Complex solutions
        sqrt_discriminant = sqrt(complex(discriminant))
        x1 = (-b + sqrt_discriminant) / (2*a)
        x2 = (-b - sqrt_discriminant) / (2*a)
    end
    
    return (x1, x2)
end

# Example usage:
println("Example: Solve x^2 - 5x + 6 = 0")
solutions = solve_quadratic(1, -5, 6)
println("Solutions: x1 = $(solutions[1]), x2 = $(solutions[2])")

println("\nExample: Solve x^2 + 2x + 5 = 0 (complex solutions)")
solutions_complex = solve_quadratic(1, 2, 5)
println("Solutions: x1 = $(solutions_complex[1]), x2 = $(solutions_complex[2])")

println("\nExample: Solve x^2 - 4x + 4 = 0 (repeated root)")
solutions_repeated = solve_quadratic(1, -4, 4)
println("Solutions: x1 = $(solutions_repeated[1]), x2 = $(solutions_repeated[2])")