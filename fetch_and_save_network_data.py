import asyncio
import aiohttp
import random
import string
import os

async def fetch_and_save_network_data(url):
    """
    异步获取网络数据并保存到随机命名的.dart文件中
    """
    try:
        # 生成随机文件名
        random_filename = generate_random_filename()
        
        # 异步获取网络数据
        async with aiohttp.ClientSession() as session:
            async with session.get(url) as response:
                data = await response.text()
        
        # 将数据写入.dart文件
        async with aiofiles.open(random_filename, 'w', encoding='utf-8') as file:
            await file.write(data)
        
        print(f'数据已保存到文件: {random_filename}')
        return random_filename
    except Exception as e:
        print(f'获取或保存数据时发生错误: {e}')
        raise

def generate_random_filename():
    """
    生成随机.dart文件名
    """
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f'/workspace/{random_string}.dart'

# 为了在Python中使用异步函数，我们需要定义一个主函数
async def main():
    try:
        # 使用示例URL
        url = 'https://httpbin.org/json'  # 这是一个返回JSON的测试API
        
        filename = await fetch_and_save_network_data(url)
        print(f'成功保存数据到: {filename}')
    except Exception as e:
        print(f'执行失败: {e}')

# 注意：在Python中运行此脚本需要安装aiohttp和aiofiles
# pip install aiohttp aiofiles