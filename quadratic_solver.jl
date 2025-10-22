"""
Function to solve quadratic equations of the form ax^2 + bx + c = 0
Returns a tuple of the two solutions (x1, x2)
"""
function solve_quadratic(a, b, c)
    # Calculate discriminant
    discriminant = b^2 - 4*a*c
    
    # Check if discriminant is negative (complex solutions)
    if discriminant < 0
        real_part = -b / (2*a)
        imaginary_part = sqrt(-discriminant) / (2*a)
        x1 = complex(real_part, imaginary_part)
        x2 = complex(real_part, -imaginary_part)
    else
        # Real solutions
        sqrt_discriminant = sqrt(discriminant)
        x1 = (-b + sqrt_discriminant) / (2*a)
        x2 = (-b - sqrt_discriminant) / (2*a)
    end
    
    return (x1, x2)
end

# Example usage:
# a, b, c = 1, -5, 6  # x^2 - 5x + 6 = 0
# solutions = solve_quadratic(a, b, c)
# println("Solutions: ", solutions)