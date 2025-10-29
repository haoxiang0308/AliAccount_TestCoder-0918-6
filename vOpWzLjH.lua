-- Lua function to calculate circle area
local function areaOfCircle(radius)
    -- Validate input
    assert(type(radius) == "number", "Radius must be a number")
    assert(radius >= 0, "Radius must be non-negative")
    
    -- Calculate and return area
    local area = math.pi * radius * radius
    return area
end

-- Example usage
-- print(areaOfCircle(3))
