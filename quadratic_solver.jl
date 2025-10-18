"""
Функция для решения квадратного уравнения вида ax^2 + bx + c = 0
Возвращает кортеж из двух корней (x1, x2) или nothing, если действительных корней нет
"""
function solve_quadratic(a, b, c)
    # Проверяем, что a не равно 0 (иначе это не квадратное уравнение)
    if a == 0
        if b == 0
            # Если a и b равны 0, то уравнение вырождается в c = 0
            if c == 0
                return "Бесконечное количество решений"
            else
                return "Нет решений"
            end
        else
            # Линейное уравнение bx + c = 0
            x = -c / b
            return (x, x)  # Возвращаем одинаковые значения для совместимости
        end
    end
    
    # Вычисляем дискриминант
    discriminant = b^2 - 4*a*c
    
    if discriminant > 0
        # Два различных действительных корня
        x1 = (-b + sqrt(discriminant)) / (2*a)
        x2 = (-b - sqrt(discriminant)) / (2*a)
        return (x1, x2)
    elseif discriminant == 0
        # Один действительный корень (кратный)
        x = -b / (2*a)
        return (x, x)
    else
        # Комплексные корни
        real_part = -b / (2*a)
        imag_part = sqrt(-discriminant) / (2*a)
        x1 = complex(real_part, imag_part)
        x2 = complex(real_part, -imag_part)
        return (x1, x2)
    end
end

# Примеры использования
println("Примеры решения квадратных уравнений:")
println("x^2 - 5x + 6 = 0: ", solve_quadratic(1, -5, 6))
println("x^2 - 4x + 4 = 0: ", solve_quadratic(1, -4, 4))
println("x^2 + x + 1 = 0: ", solve_quadratic(1, 1, 1))
println("2x + 6 = 0: ", solve_quadratic(0, 2, 6))