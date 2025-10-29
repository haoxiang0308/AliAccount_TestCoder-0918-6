-- Function to calculate area of a circle
local calculateArea = function(r)
    if not r or type(r) ~= "number" or r < 0 then
        return nil, "Invalid radius: must be a non-negative number"
    end
    return math.pi * r^2
end

return {
    circle_area = calculateArea
}
