function solve_quadratic(a, b, c)
    # Проверка на случай, если a равно 0 (не квадратное уравнение)
    if a == 0
        if b == 0
            if c == 0
                return "Бесконечное количество решений"
            else
                return "Нет решений"
            end
        else
            # Линейное уравнение bx + c = 0
            return [-c / b]
        end
    end
    
    # Вычисление дискриминанта
    discriminant = b^2 - 4*a*c
    
    if discriminant > 0
        # Два различных действительных корня
        sqrt_discriminant = sqrt(discriminant)
        x1 = (-b + sqrt_discriminant) / (2*a)
        x2 = (-b - sqrt_discriminant) / (2*a)
        return [x1, x2]
    elseif discriminant == 0
        # Один действительный корень (кратный корень)
        x = -b / (2*a)
        return [x]
    else
        # Комплексные корни
        real_part = -b / (2*a)
        imaginary_part = sqrt(-discriminant) / (2*a)
        x1 = complex(real_part, imaginary_part)
        x2 = complex(real_part, -imaginary_part)
        return [x1, x2]
    end
end

# Пример использования
println("Примеры решений квадратных уравнений:")
println("x^2 - 5x + 6 = 0 -> ", solve_quadratic(1, -5, 6))
println("x^2 - 2x + 1 = 0 -> ", solve_quadratic(1, -2, 1))
println("x^2 + 1 = 0 -> ", solve_quadratic(1, 0, 1))
println("2x + 3 = 0 -> ", solve_quadratic(0, 2, 3))