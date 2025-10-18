import random
import string
from dataclasses import dataclass
from datetime import datetime

# 定义一个数据类表示坐标点（类似Scala的样例类）
@dataclass
class Point:
    x: float
    y: float
    
    def __str__(self):
        return f"Point({self.x}, {self.y})"

# 创建一个示例点
point = Point(3.5, 4.2)

# 生成随机文件名
random_filename = f"point_{''.join(random.choices(string.ascii_lowercase + string.digits, k=8))}.txt"

# 将点信息写入文件
with open(random_filename, 'w') as f:
    f.write(str(point))

print(f"坐标点已保存到文件: {random_filename}")
print(f"点的坐标: {point}")