-- Lua script to store student grades in a table and calculate average score

-- Create a table to store student grades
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

-- Print results
print("Student Grades:")
for i, student in ipairs(student_grades) do
    print(i .. ". " .. student.name .. ": " .. student.grade)
end

print("\nAverage Grade: " .. string.format("%.2f", average_grade))

-- Return the table and average for further use
return {
    students = student_grades,
    average = average_grade
}