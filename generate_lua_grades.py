import random
import os

# 学生成绩数据
student_grades = [
    {"name": "张三", "score": 85},
    {"name": "李四", "score": 92},
    {"name": "王五", "score": 78},
    {"name": "赵六", "score": 88},
    {"name": "钱七", "score": 95}
]

# 计算平均分
def calculate_average(grades):
    total = sum(student["score"] for student in grades)
    count = len(grades)
    if count > 0:
        return total / count
    else:
        return 0

average_score = calculate_average(student_grades)

# 生成随机文件名
random_filename = f"grades_{random.randint(100000, 999999)}.lua"

# 创建Lua文件内容
lua_content = "-- 学生成绩数据\n"
lua_content += "local student_grades = {\n"
for student in student_grades:
    lua_content += f'    {{name = "{student["name"]}", score = {student["score"]}}},\n'
lua_content += "}\n"
lua_content += f'local average_score = {average_score:.2f}\n'
lua_content += "\nreturn {\n    students = student_grades,\n    average = average_score\n}\n"

# 写入文件
with open(random_filename, "w", encoding="utf-8") as file:
    file.write(lua_content)

print(f"学生成绩数据已保存到文件: {random_filename}")
print("\n学生成绩:")
for student in student_grades:
    print(f"  {student['name']}: {student['score']}")

print(f"\n平均分: {average_score:.2f}")