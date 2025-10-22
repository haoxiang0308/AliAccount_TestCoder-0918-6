import random
import string

# 模拟Scala样例类的Python类
class Point:
    def __init__(self, x, y):
        self.x = x
        self.y = y
    
    def __repr__(self):
        return f"Point({self.x}, {self.y})"
    
    def to_string(self):
        return f"Point({self.x}, {self.y})"

# 创建一个示例点
point = Point(3.5, 7.2)

# 生成随机文件名
random_filename = "point_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + ".txt"

# 将坐标点信息保存到随机命名的文件中
with open(random_filename, 'w') as file:
    file.write(point.to_string())

print(f"坐标点已保存到文件: {random_filename}")
print(f"坐标点信息: {point}")