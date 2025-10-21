-- Функция Lua для вычисления площади круга
local GeometryCircle = {}

-- Вычисляет площадь круга по радиусу
function GeometryCircle.area(radius)
    -- Проверяем, что радиус - число
    if type(radius) ~= "number" then
        error("Радиус должен быть числовым значением, получено: " .. type(radius))
    end
    
    -- Проверяем, что радиус не отрицательный
    if radius < 0 then
        error("Радиус не может быть отрицательным, получен: " .. radius)
    end
    
    -- Вычисляем площадь по формуле: π * r^2
    local area = math.pi * radius * radius
    return area
end

-- Вычисляет площадь круга с округлением до заданного числа знаков после запятой
function GeometryCircle.areaRounded(radius, decimals)
    local area = GeometryCircle.area(radius)
    
    -- Устанавливаем количество знаков по умолчанию
    if type(decimals) ~= "number" or decimals < 0 then
        decimals = 2
    end
    
    local multiplier = 10 ^ decimals
    return math.floor(area * multiplier + 0.5) / multiplier
end

-- Вычисляет радиус по заданной площади
function GeometryCircle.radiusFromArea(area)
    if type(area) ~= "number" or area < 0 then
        error("Площадь должна быть неотрицательным числом, получено: " .. type(area))
    end
    
    return math.sqrt(area / math.pi)
end

return GeometryCircle