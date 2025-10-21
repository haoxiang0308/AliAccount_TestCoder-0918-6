-- Функция Lua для вычисления площади круга
local RoundArea = {}

-- Основная функция для вычисления площади круга
function RoundArea.calculate(radius)
    -- Проверяем, что радиус - число
    if type(radius) ~= "number" then
        error("Радиус должен быть числом, получено: " .. type(radius))
    end
    
    -- Проверяем, что радиус не отрицательный
    if radius < 0 then
        error("Радиус не может быть отрицательным, получен: " .. radius)
    end
    
    -- Вычисляем площадь по формуле: π * r^2
    local area = math.pi * radius * radius
    return area
end

-- Функция для вычисления площади с округлением до ближайшего целого
function RoundArea.calculateInteger(radius)
    local area = RoundArea.calculate(radius)
    return math.floor(area + 0.5)
end

-- Функция для вычисления площади с заданным количеством знаков после запятой
function RoundArea.calculatePrecise(radius, decimals)
    if type(decimals) ~= "number" or decimals < 0 then
        decimals = 2  -- по умолчанию 2 знака после запятой
    end
    
    local area = RoundArea.calculate(radius)
    local multiplier = 10 ^ decimals
    return math.floor(area * multiplier + 0.5) / multiplier
end

return RoundArea