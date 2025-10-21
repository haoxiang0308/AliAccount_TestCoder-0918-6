-- Функция Lua для вычисления площади круга
local CircleArea = {}

-- Основная функция вычисления площади круга
function CircleArea.calculate(radius)
    -- Проверяем, что радиус - число
    if type(radius) ~= "number" then
        error("Радиус должен быть числовым значением")
    end
    
    -- Проверяем, что радиус не отрицательный
    if radius < 0 then
        error("Радиус не может быть отрицательным")
    end
    
    -- Вычисляем площадь: π * r^2
    local area = math.pi * radius * radius
    return area
end

-- Альтернативная функция с округлением до заданного количества знаков после запятой
function CircleArea.calculateRounded(radius, precision)
    precision = precision or 2  -- по умолчанию 2 знака после запятой
    local area = CircleArea.calculate(radius)
    local power = 10 ^ precision
    return math.floor(area * power + 0.5) / power
end

-- Функция для вычисления площади с форматированным выводом
function CircleArea.calculateFormatted(radius, precision)
    local area = CircleArea.calculateRounded(radius, precision or 2)
    return string.format("Площадь круга с радиусом %.2f равна %.2f", radius, area)
end

return CircleArea