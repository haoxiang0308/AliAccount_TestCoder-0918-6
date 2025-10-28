function solve_quadratic(a, b, c)
    # Вычисляем дискриминант
    discriminant = b^2 - 4a*c
    
    if discriminant > 0
        # Два вещественных корня
        root1 = (-b + sqrt(discriminant)) / (2a)
        root2 = (-b - sqrt(discriminant)) / (2a)
        return (root1, root2)
    elseif discriminant == 0
        # Один вещественный корень
        root = -b / (2a)
        return (root, root)
    else
        # Комплексные корни
        real_part = -b / (2a)
        imag_part = sqrt(-discriminant) / (2a)
        root1 = complex(real_part, imag_part)
        root2 = complex(real_part, -imag_part)
        return (root1, root2)
    end
end

# Пример использования
println("Примеры решения квадратных уравнений:")
println("x^2 - 5x + 6 = 0: ", solve_quadratic(1, -5, 6))
println("x^2 - 2x + 1 = 0: ", solve_quadratic(1, -2, 1))
println("x^2 + 1 = 0: ", solve_quadratic(1, 0, 1))