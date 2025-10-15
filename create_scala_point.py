import uuid
import os

# 生成随机文件名
random_filename = f"point_{str(uuid.uuid4())[:8]}.scala"

# 定义Scala样例类的内容并直接插入坐标值
point_x = 3.5
point_y = 7.2
scala_content = f'''// 随机生成的坐标点文件
case class Point(x: Double, y: Double) {{
  override def toString: String = s"Point($$x, $$y)"
}}

// 示例点实例
val examplePoint = Point({point_x}, {point_y})
'''

# 将内容写入随机命名的文件
with open(random_filename, 'w') as f:
    f.write(scala_content)

print(f"Scala样例类已保存到文件: {random_filename}")
print("文件内容:")
print(scala_content)