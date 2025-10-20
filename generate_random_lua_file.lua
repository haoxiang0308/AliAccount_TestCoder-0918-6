-- Function to generate a random string for the filename
function randomString(length)
    local result = ""
    local charset = "abcdefghijklmnopqrstuvwxyz0123456789"
    
    math.randomseed(os.time())
    for i = 1, length do
        local randomIndex = math.random(1, #charset)
        result = result .. charset:sub(randomIndex, randomIndex)
    end
    
    return result
end

-- Lua table to store student grades
local studentGrades = {
    {name = "Alice", grade = 85},
    {name = "Bob", grade = 92},
    {name = "Charlie", grade = 78},
    {name = "Diana", grade = 96},
    {name = "Eve", grade = 88}
}

-- Function to calculate average grade
function calculateAverage(grades)
    local total = 0
    local count = 0
    
    for i, student in ipairs(grades) do
        total = total + student.grade
        count = count + 1
    end
    
    if count > 0 then
        return total / count
    else
        return 0
    end
end

-- Calculate the average
local averageGrade = calculateAverage(studentGrades)

-- Generate a random filename
local randomName = randomString(10)
local fileName = randomName .. ".lua"

-- Create and write to the random-named file
local file = io.open(fileName, "w")
if file then
    file:write("-- Student grades data\n")
    file:write("local studentData = {\n")
    
    for i, student in ipairs(studentGrades) do
        file:write("    {name = \"" .. student.name .. "\", grade = " .. student.grade .. "},\n")
    end
    
    file:write("}\n\n")
    file:write("-- Average grade\n")
    file:write("local average = " .. string.format("%.2f", averageGrade) .. "\n\n")
    file:write("return {students = studentData, average = average}\n")
    
    file:close()
    
    print("Data saved to: " .. fileName)
    print("\nStudent Grades:")
    for i, student in ipairs(studentGrades) do
        print(student.name .. ": " .. student.grade)
    end
    print("\nAverage Grade: " .. string.format("%.2f", averageGrade))
else
    print("Error: Could not create file " .. fileName)
end