-- Calculate the area of a circle
local function areaOfCircle(radius)
    -- Check if radius is valid
    if type(radius) ~= "number" then
        error("Radius must be a number, got " .. type(radius))
    end
    
    if radius < 0 then
        error("Radius cannot be negative, got " .. radius)
    end
    
    -- Calculate area using the formula A = π * r^2
    local area = math.pi * radius * radius
    return area
end

-- Export the function
areaOfCircle = areaOfCircle
