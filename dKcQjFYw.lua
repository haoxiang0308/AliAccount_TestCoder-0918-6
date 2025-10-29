-- Function to compute the area of a circle
local function getCircleArea(r)
    if type(r) ~= "number" then
        error("Radius must be a number")
    end
    if r < 0 then
        error("Radius cannot be negative")
    end
    return math.pi * r * r
end

-- Usage example:
-- local area = getCircleArea(7)
-- print("Area:", area)
