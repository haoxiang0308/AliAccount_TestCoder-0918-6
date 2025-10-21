-- Lua модуль для геометрических вычислений круга
local CircleGeometry = {}

-- Константа π (пи)
local PI = math.pi

-- Функция для вычисления площади круга
function CircleGeometry.area(radius)
    -- Проверяем, что радиус - это число
    if type(radius) ~= "number" then
        error("Ошибка: радиус должен быть числовым значением, получено: " .. type(radius))
    end
    
    -- Проверяем, что радиус не отрицательный
    if radius < 0 then
        error("Ошибка: радиус не может быть отрицательным, получено: " .. radius)
    end
    
    -- Вычисляем площадь по формуле: π * r^2
    return PI * radius * radius
end

-- Функция для вычисления длины окружности (для дополнительного функционала)
function CircleGeometry.circumference(radius)
    if type(radius) ~= "number" then
        error("Ошибка: радиус должен быть числовым значением, получено: " .. type(radius))
    end
    
    if radius < 0 then
        error("Ошибка: радиус не может быть отрицательным, получено: " .. radius)
    end
    
    return 2 * PI * radius
end

-- Возвращаем модуль
return CircleGeometry