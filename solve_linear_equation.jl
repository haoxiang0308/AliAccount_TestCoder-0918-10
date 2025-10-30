# Función para resolver una ecuación lineal de la forma ax + b = 0
function solve_linear_equation(a, b)
    if a == 0
        if b == 0
            return "Infinitas soluciones (cualquier x satisface la ecuación)"
        else
            return "No tiene solución (ecuación inconsistente)"
        end
    else
        x = -b / a
        return x
    end
end

# Ejemplo de uso
println("Ejemplo: resolver 2x + 4 = 0")
result = solve_linear_equation(2, 4)
println("x = ", result)

println("\nEjemplo: resolver 0x + 0 = 0")
result = solve_linear_equation(0, 0)
println("Resultado: ", result)

println("\nEjemplo: resolver 0x + 5 = 0")
result = solve_linear_equation(0, 5)
println("Resultado: ", result)