-- Функция Lua для вычисления площади круга
local function getCircleArea(r)
    -- Проверяем, что радиус является числом
    if type(r) ~= "number" then
        error("Ошибка: радиус должен быть числом")
    end
    
    -- Проверяем, что радиус не отрицательный
    if r < 0 then
        error("Ошибка: радиус не может быть отрицательным")
    end
    
    -- Вычисляем площадь круга по формуле: π * r^2
    local area = math.pi * r * r
    return area
end

-- Возвращаем функцию
return getCircleArea

-- Демонстрация использования
local radius = 3
local area = getCircleArea(radius)
print(string.format("Площадь круга с радиусом %.2f равна %.2f", radius, area))