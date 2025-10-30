# Function to solve a linear equation of the form ax + b = 0
function solve_linear(a, b)
    if a == 0
        if b == 0
            return "Infinite solutions (any x satisfies the equation)"
        else
            return "No solution (inconsistent equation)"
        end
    else
        return -b / a
    end
end

# Example usage:
# println(solve_linear(2, -4))  # Should output 2.0
# println(solve_linear(0, 5))   # Should output "No solution"
# println(solve_linear(0, 0))   # Should output "Infinite solutions"