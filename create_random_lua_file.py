import random
import string
import os

def generate_random_filename():
    """Generate a random Lua filename"""
    letters = string.ascii_lowercase + string.digits
    random_string = ''.join(random.choice(letters) for i in range(10))
    return f"{random_string}.lua"

def create_lua_file_with_grades():
    """Create a Lua file with student grades table and average calculation"""
    # Student grades data
    student_grades = {
        "Alice": 85,
        "Bob": 92,
        "Charlie": 78,
        "Diana": 96,
        "Eve": 88
    }
    
    # Calculate average
    total = sum(student_grades.values())
    average = total / len(student_grades)
    
    # Generate random filename
    filename = generate_random_filename()
    
    # Create Lua file content
    lua_content = f"""-- Lua table storing student grades and calculating average score
-- Generated file: {filename}

-- Table to store student grades
local student_grades = {{
"""
    
    # Add student grades to the table
    for name, grade in student_grades.items():
        lua_content += f'    ["{name}"] = {grade},\n'
    
    lua_content += f"""}}

-- Function to calculate average score
function calculate_average(grades)
    local total = 0
    local count = 0
    
    for name, grade in pairs(grades) do
        total = total + grade
        count = count + 1
    end
    
    if count == 0 then
        return 0
    else
        return total / count
    end
end

-- Calculate and print the average score
local avg_score = calculate_average(student_grades)

print("Student Grades:")
for name, grade in pairs(student_grades) do
    print(name .. ": " .. grade)
end

print("\\nAverage Score: " .. string.format("%.2f", avg_score))

-- Return the table and average
return {{
    grades = student_grades,
    average = avg_score
}}
"""
    
    # Write to file
    filepath = os.path.join("/workspace", filename)
    with open(filepath, 'w') as f:
        f.write(lua_content)
    
    print(f"Created Lua file: {filepath}")
    print(f"Student grades: {student_grades}")
    print(f"Average score: {average:.2f}")
    
    return filepath

if __name__ == "__main__":
    create_lua_file_with_grades()