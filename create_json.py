import json
import random
import string

# API响应数据
data = {
    'users': [
        {'id': 1, 'name': 'Alice', 'email': 'alice@example.com'},
        {'id': 2, 'name': 'Bob', 'email': 'bob@example.com'}
    ],
    'total': 2,
    'status': 'success'
}

# 生成随机文件名
filename = '/workspace/' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.json'

# 写入JSON文件
with open(filename, 'w') as f:
    json.dump(data, f, indent=2)

print(f"JSON文件已创建: {filename}")