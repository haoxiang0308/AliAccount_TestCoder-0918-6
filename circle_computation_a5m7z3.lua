-- Lua функция для вычисления площади круга
local M = {}

-- Основная функция для вычисления площади круга
function M.compute_area(radius)
    -- Проверка на валидность входных данных
    if type(radius) ~= "number" then
        error("Ошибка: радиус должен быть числовым значением")
    end
    
    if radius < 0 then
        error("Ошибка: радиус не может быть отрицательным числом")
    end
    
    -- Формула для вычисления площади круга: π * r^2
    local area = math.pi * radius * radius
    
    return area
end

-- Вспомогательная функция для округления результата
function M.compute_area_rounded(radius, decimal_places)
    decimal_places = decimal_places or 2
    local area = M.compute_area(radius)
    local multiplier = 10 ^ decimal_places
    return math.floor(area * multiplier + 0.5) / multiplier
end

-- Возвращаем модуль
return M