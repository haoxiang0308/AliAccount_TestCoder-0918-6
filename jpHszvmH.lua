--- Lua function to calculate the area of a circle
-- @param radius The radius of the circle
-- @return The area of the circle
local function circleArea(radius)
    if radius <= 0 then
        error("Radius must be positive")
    end
    return math.pi * radius^2
end

-- Example usage:
-- local area = circleArea(10)
-- print("The area is: " .. area)
