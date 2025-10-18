import random
import string

def generate_random_filename():
    """生成随机的Lua文件名"""
    random_part = ''.join(random.choices(string.ascii_letters + string.digits, k=8))
    return f"student_data_{random_part}.lua"

# 学生成绩数据
student_grades = {
    "Alice": 85,
    "Bob": 92,
    "Charlie": 78,
    "Diana": 96,
    "Eve": 88
}

# 计算平均分
total = sum(student_grades.values())
count = len(student_grades)
average = total / count

# 生成随机文件名
random_filename = generate_random_filename()

# 创建Lua文件并写入内容
with open(f"/workspace/{random_filename}", "w", encoding="utf-8") as file:
    file.write("-- 学生成绩数据\n")
    file.write("local student_grades = {\n")
    
    for name, grade in student_grades.items():
        file.write(f'    ["{name}"] = {grade},\n')
    
    file.write("}\n\n")
    file.write(f"-- 总分: {total}\n")
    file.write(f"-- 学生人数: {count}\n")
    file.write(f"-- 平均分: {average:.2f}\n")
    file.write("\nreturn {\n")
    file.write("    grades = student_grades,\n")
    file.write(f"    total = {total},\n")
    file.write(f"    count = {count},\n")
    file.write(f"    average = {average:.2f}\n")
    file.write("}\n")

print(f"文件已保存为: {random_filename}")