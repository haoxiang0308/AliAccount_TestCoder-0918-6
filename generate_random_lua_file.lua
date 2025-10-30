-- Script to create a random-named Lua file with student grades and average

-- Function to generate a random string
local function random_string(length)
    local result = {}
    for i = 1, length do
        -- Generate random character (a-z, A-Z, 0-9)
        local char_type = math.random(3)
        local char
        if char_type == 1 then -- lowercase
            char = string.char(math.random(97, 122))
        elseif char_type == 2 then -- uppercase
            char = string.char(math.random(65, 90))
        else -- digit
            char = string.char(math.random(48, 57))
        end
        result[i] = char
    end
    return table.concat(result)
end

-- Student grades table
local student_grades = {
    {name = "Alice", grade = 85},
    {name = "Bob", grade = 92},
    {name = "Charlie", grade = 78},
    {name = "Diana", grade = 96},
    {name = "Eve", grade = 88}
}

-- Function to calculate average grade
local function calculate_average(grades)
    local sum = 0
    local count = #grades
    
    for i = 1, count do
        sum = sum + grades[i].grade
    end
    
    if count > 0 then
        return sum / count
    else
        return 0
    end
end

-- Calculate average
local average_grade = calculate_average(student_grades)

-- Generate a random filename
local random_name = random_string(10)
local filename = random_name .. ".lua"

-- Create and write to the random-named file
local file = io.open(filename, "w")
if file then
    file:write("-- Student grades and average score\n")
    file:write("local student_data = {\n")
    file:write("    students = {\n")
    
    for i, student in ipairs(student_grades) do
        file:write("        {name = \"" .. student.name .. "\", grade = " .. student.grade .. "},\n")
    end
    
    file:write("    },\n")
    file:write("    average = " .. string.format("%.2f", average_grade) .. "\n")
    file:write("}\n\n")
    file:write("return student_data\n")
    
    file:close()
    
    print("Student grades and average saved to: " .. filename)
    print("Average grade: " .. string.format("%.2f", average_grade))
else
    print("Error: Could not create file " .. filename)
end