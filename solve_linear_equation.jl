function solve_linear_equation(a, b)
    if a == 0
        if b == 0
            return "Infinitely many solutions"
        else
            return "No solution"
        end
    else
        return -b / a
    end
end