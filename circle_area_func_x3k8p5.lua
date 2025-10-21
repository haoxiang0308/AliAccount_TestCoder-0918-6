-- Lua функция для вычисления площади круга
local CircleAreaFunc = {}

-- Основная функция для вычисления площади круга
function CircleAreaFunc.compute(radius)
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

-- Функция для вычисления площади круга с форматированным выводом
function CircleAreaFunc.computeFormatted(radius, decimals)
    local area = CircleAreaFunc.compute(radius)
    
    -- Устанавливаем количество знаков после запятой по умолчанию
    if type(decimals) ~= "number" or decimals < 0 then
        decimals = 2
    end
    
    -- Форматируем число с заданным количеством знаков после запятой
    local formatString = "%." .. decimals .. "f"
    return string.format(formatString, area)
end

-- Функция для проверки, является ли значение допустимым радиусом
function CircleAreaFunc.isValidRadius(radius)
    return type(radius) == "number" and radius >= 0
end

return CircleAreaFunc