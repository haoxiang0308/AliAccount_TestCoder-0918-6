-- 生成随机文件名的函数
local function generate_random_filename()
    local chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    local filename = "student_data_"
    
    for i = 1, 8 do
        local index = math.random(1, #chars)
        filename = filename .. chars:sub(index, index)
    end
    
    filename = filename .. ".lua"
    return filename
end

-- Lua表存储学生成绩
local student_grades = {
    ["Alice"] = 85,
    ["Bob"] = 92,
    ["Charlie"] = 78,
    ["Diana"] = 96,
    ["Eve"] = 88
}

-- 计算平均分
local total = 0
local count = 0

for name, grade in pairs(student_grades) do
    total = total + grade
    count = count + 1
end

local average = total / count

-- 生成随机文件名
local random_filename = generate_random_filename()

-- 创建文件并写入内容
local file = io.open(random_filename, "w")
if file then
    file:write("-- 学生成绩数据\n")
    file:write("local student_grades = {\n")
    
    for name, grade in pairs(student_grades) do
        file:write(string.format("    [\"%s\"] = %d,\n", name, grade))
    end
    
    file:write("}\n\n")
    file:write(string.format("-- 总分: %.2f\n", total))
    file:write(string.format("-- 学生人数: %d\n", count))
    file:write(string.format("-- 平均分: %.2f\n", average))
    file:write("\nreturn {\n")
    file:write("    grades = student_grades,\n")
    file:write(string.format("    total = %.2f,\n", total))
    file:write(string.format("    count = %d,\n", count))
    file:write(string.format("    average = %.2f\n", average))
    file:write("}\n")
    
    file:close()
    print("文件已保存为: " .. random_filename)
else
    print("无法创建文件: " .. random_filename)
end