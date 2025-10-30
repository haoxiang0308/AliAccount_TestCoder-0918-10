# Function to solve quadratic equations of the form ax^2 + bx + c = 0
function solve_quadratic(a, b, c)
    # Check if 'a' is zero (which would make it a linear equation)
    if a == 0
        if b == 0
            # If both a and b are zero, there's no solution or infinite solutions
            if c == 0
                println("Infinite solutions (0 = 0)")
                return []
            else
                println("No solution (contradiction)")
                return []
            end
        else
            # Linear equation: bx + c = 0, so x = -c/b
            x = -c / b
            println("Linear equation solution: x = $x")
            return [x]
        end
    end
    
    # Calculate the discriminant
    discriminant = b^2 - 4*a*c
    
    if discriminant > 0
        # Two real solutions
        x1 = (-b + sqrt(discriminant)) / (2*a)
        x2 = (-b - sqrt(discriminant)) / (2*a)
        println("Two real solutions:")
        println("x1 = $x1")
        println("x2 = $x2")
        return [x1, x2]
    elseif discriminant == 0
        # One real solution
        x = -b / (2*a)
        println("One real solution (repeated root): x = $x")
        return [x]
    else
        # Complex solutions
        real_part = -b / (2*a)
        imaginary_part = sqrt(-discriminant) / (2*a)
        x1 = complex(real_part, imaginary_part)
        x2 = complex(real_part, -imaginary_part)
        println("Two complex solutions:")
        println("x1 = $x1")
        println("x2 = $x2")
        return [x1, x2]
    end
end

# Example usage:
# solve_quadratic(1, -5, 6)  # x^2 - 5x + 6 = 0 (should give x = 2, 3)
# solve_quadratic(1, -2, 1)  # x^2 - 2x + 1 = 0 (should give x = 1 repeated)
# solve_quadratic(1, 0, 1)   # x^2 + 1 = 0 (should give x = ±i)