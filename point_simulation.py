import uuid

# 模拟Scala样例类的行为
class Point:
    def __init__(self, x: float, y: float):
        self.x = x
        self.y = y
    
    def __str__(self):
        return f"Point({self.x}, {self.y})"
    
    def __repr__(self):
        return self.__str__()
    
    # 模拟样例类的copy方法
    def copy(self, **kwargs):
        new_x = kwargs.get('x', self.x)
        new_y = kwargs.get('y', self.y)
        return Point(new_x, new_y)

# 创建一个坐标点实例
point = Point(3.5, 7.2)

# 生成随机文件名
random_file_name = f"point_{str(uuid.uuid4())[:8]}.txt"

# 将坐标点信息保存到文件
with open(random_file_name, 'w') as file:
    file.write(str(point))

print(f"坐标点已保存到文件: {random_file_name}")
print(f"坐标点信息: {point}")

# 验证文件内容
with open(random_file_name, 'r') as file:
    content = file.read()
    print(f"从文件读取的内容: {content}")