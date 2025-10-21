-- Lua функция для вычисления площади круга
local Circle = {}

function Circle.area(radius)
    if type(radius) ~= "number" then
        error("Радиус должен быть числом")
    end
    
    if radius < 0 then
        error("Радиус не может быть отрицательным")
    end
    
    return math.pi * radius * radius
end

-- Пример использования
local test_radius = 7
local result = Circle.area(test_radius)
print("Площадь круга с радиусом " .. test_radius .. " равна " .. result)

return Circle