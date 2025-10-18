"""
Function to solve quadratic equations of the form ax² + bx + c = 0
Returns a tuple of the solutions (x₁, x₂), or a message if no real solutions exist
"""
function solve_quadratic(a::Float64, b::Float64, c::Float64)
    # Calculate discriminant
    discriminant = b^2 - 4*a*c
    
    if discriminant > 0
        # Two real solutions
        x1 = (-b + sqrt(discriminant)) / (2*a)
        x2 = (-b - sqrt(discriminant)) / (2*a)
        return (x1, x2)
    elseif discriminant == 0
        # One real solution
        x = -b / (2*a)
        return (x, x)
    else
        # No real solutions (complex solutions)
        real_part = -b / (2*a)
        imaginary_part = sqrt(-discriminant) / (2*a)
        x1 = complex(real_part, imaginary_part)
        x2 = complex(real_part, -imaginary_part)
        return (x1, x2)
    end
end

# Example usage:
println("Example: solving x² - 5x + 6 = 0")
solutions = solve_quadratic(1.0, -5.0, 6.0)
println("Solutions: ", solutions)

println("\nExample: solving x² + 2x + 5 = 0 (complex solutions)")
solutions_complex = solve_quadratic(1.0, 2.0, 5.0)
println("Solutions: ", solutions_complex)

println("\nExample: solving x² - 4x + 4 = 0 (one solution)")
solutions_single = solve_quadratic(1.0, -4.0, 4.0)
println("Solutions: ", solutions_single)