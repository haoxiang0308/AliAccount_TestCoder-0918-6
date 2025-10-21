-- Lua функция для вычисления площади круга
local CircleMath = {}

-- Вычисляет площадь круга по радиусу
function CircleMath.area(radius)
    -- Проверка типа радиуса
    if type(radius) ~= "number" then
        error("Неверный тип аргумента: ожидается число, получено " .. type(radius))
    end
    
    -- Проверка, что радиус не отрицательный
    if radius < 0 then
        error("Радиус не может быть отрицательным: " .. radius)
    end
    
    -- Вычисление площади по формуле: π * r^2
    return math.pi * radius * radius
end

-- Вспомогательная функция для вычисления радиуса по площади
function CircleMath.radius(area)
    if type(area) ~= "number" or area < 0 then
        error("Площадь должна быть неотрицательным числом")
    end
    
    return math.sqrt(area / math.pi)
end

-- Возвращаем таблицу с функциями
return CircleMath