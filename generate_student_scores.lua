#!/usr/bin/env lua

-- Function to generate a random filename
local function generate_random_filename()
    local random_string = {}
    for i = 1, 10 do
        random_string[i] = string.char(math.random(97, 122)) -- ASCII 'a' to 'z'
    end
    return table.concat(random_string) .. ".lua"
end

-- Create a table to store student scores
local student_scores = {
    {name = "Alice", score = 85},
    {name = "Bob", score = 92},
    {name = "Charlie", score = 78},
    {name = "Diana", score = 96},
    {name = "Eve", score = 88}
}

-- Calculate average score
local total_score = 0
local count = #student_scores

for i, student in ipairs(student_scores) do
    total_score = total_score + student.score
end

local average_score = total_score / count

-- Print the results
print("Student Scores:")
for i, student in ipairs(student_scores) do
    print("  " .. student.name .. ": " .. student.score)
end
print("Average Score: " .. average_score)

-- Generate a random filename
local filename = generate_random_filename()

-- Write the Lua table and average to the file
local file = io.open(filename, "w")
if file then
    file:write("-- Student scores and average\n")
    file:write("local student_scores = {\n")
    for i, student in ipairs(student_scores) do
        file:write("  {name = \"" .. student.name .. "\", score = " .. student.score .. "},\n")
    end
    file:write("}\n\n")
    file:write("local average_score = " .. average_score .. "\n\n")
    file:write("-- Function to print scores and average\n")
    file:write("local function print_scores_and_average()\n")
    file:write("  print(\"Student Scores:\")\n")
    file:write("  for i, student in ipairs(student_scores) do\n")
    file:write("    print(\"  \" .. student.name .. \": \" .. student.score)\n")
    file:write("  end\n")
    file:write("  print(\"Average Score: \" .. average_score)\n")
    file:write("end\n\n")
    file:write("-- Uncomment the line below to print the scores and average when the file is run\n")
    file:write("-- print_scores_and_average()\n")
    file:close()
    
    print("Data saved to: " .. filename)
else
    print("Error: Could not create file " .. filename)
end