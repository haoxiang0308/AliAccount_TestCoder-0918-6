-- Функция Lua для вычисления площади круга
local CircleAreaComp = {}

-- Вычисляет площадь круга по формуле π * r^2
function CircleAreaComp.area(radius)
    -- Проверка типа аргумента
    if type(radius) ~= "number" then
        error("Радиус должен быть числом, получено: " .. type(radius))
    end
    
    -- Проверка, что радиус не отрицательный
    if radius < 0 then
        error("Радиус не может быть отрицательным, получен: " .. radius)
    end
    
    -- Вычисляем площадь
    local area = math.pi * radius * radius
    return area
end

-- Функция для вычисления площади с указанием точности
function CircleAreaComp.areaWithPrecision(radius, precision)
    local area = CircleAreaComp.area(radius)
    
    if type(precision) ~= "number" or precision < 0 then
        precision = 3  -- по умолчанию 3 знака после запятой
    end
    
    local multiplier = 10 ^ precision
    return math.floor(area * multiplier + 0.5) / multiplier
end

-- Функция для вычисления площади и возврата результата в виде строки
function CircleAreaComp.areaAsString(radius, precision)
    local area = CircleAreaComp.areaWithPrecision(radius, precision or 2)
    return tostring(area)
end

return CircleAreaComp