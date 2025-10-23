"""
Функция для решения квадратного уравнения вида ax² + bx + c = 0
Возвращает корни уравнения в виде массива
"""
function solve_quadratic(a::Float64, b::Float64, c::Float64)
    # Проверяем, является ли уравнение квадратным
    if a == 0.0
        if b == 0.0
            # Если a и b равны 0, уравнение не имеет решений или имеет бесконечное количество решений
            if c == 0.0
                return []  # Уравнение 0 = 0, все значения x являются решениями
            else
                return []  # Уравнение c = 0 при c ≠ 0, решений нет
            end
        else
            # Линейное уравнение bx + c = 0
            return [-c / b]
        end
    end
    
    # Вычисляем дискриминант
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
        imag_part = sqrt(-discriminant) / (2*a)
        x1 = complex(real_part, imag_part)
        x2 = complex(real_part, -imag_part)
        return [x1, x2]
    end
end

# Примеры использования
println("Примеры решения квадратных уравнений:")
println("x² - 5x + 6 = 0: ", solve_quadratic(1.0, -5.0, 6.0))
println("x² - 2x + 1 = 0: ", solve_quadratic(1.0, -2.0, 1.0))
println("x² + 1 = 0: ", solve_quadratic(1.0, 0.0, 1.0))