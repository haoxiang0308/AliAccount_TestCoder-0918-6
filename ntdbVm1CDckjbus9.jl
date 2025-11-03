# Función para resolver una ecuación lineal de la forma ax + b = 0
function solve_linear(a, b)
    if a == 0
        if b == 0
            return "Infinitas soluciones (cualquier x satisface la ecuación)"
        else
            return "No tiene solución (ecuación inconsistente)"
        end
    else
        return -b/a
    end
end

# Ejemplo de uso
println("Ejemplo: resolviendo 2x + 6 = 0")
result = solve_linear(2, 6)
println("x = ", result)