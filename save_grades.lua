-- 加载学生成绩数据
local grades_data = require("student_grades")

-- 生成随机文件名
math.randomseed(os.time())
local random_name = "grades_" .. math.random(100000, 999999) .. ".lua"

-- 将学生成绩数据写入随机命名的文件
local file = io.open(random_name, "w")
if file then
    file:write("-- 学生成绩数据\n")
    file:write("local student_grades = {\n")
    for i, student in ipairs(grades_data.students) do
        file:write(string.format("    {name = \"%s\", score = %d},\n", student.name, student.score))
    end
    file:write("}\n")
    file:write(string.format("local average_score = %.2f\n", grades_data.average))
    file:write("\nreturn {\n    students = student_grades,\n    average = average_score\n}\n")
    file:close()
    
    print("学生成绩数据已保存到文件: " .. random_name)
else
    print("无法创建文件: " .. random_name)
end