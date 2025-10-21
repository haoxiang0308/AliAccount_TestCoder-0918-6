-- Функция Lua для вычисления площади круга
local function calculateCircleArea(radius)
    if radius < 0 then
        error("Радиус должен быть неотрицательным числом")
    end
    
    return math.pi * radius * radius
end

-- Экспортируем функцию
return {
    area = calculateCircleArea
}

-- Пример использования (опционально)
if arg and arg[1] == "demo" then
    local radius = 10
    local area = calculateCircleArea(radius)
    print("Площадь круга с радиусом " .. radius .. " равна " .. area)
end