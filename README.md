# C++ 模板交换函数

这个项目包含一个C++模板函数，用于交换两个变量的值，并将交换前后的值保存到随机命名的文件中。

## 功能说明

- `swap<T>(T& a, T& b)`: 一个简单的模板函数，用于交换两个变量的值
- `swapAndSave<T>(T& a, T& b, const std::string& variableName)`: 交换两个变量的值并将交换前后的值保存到随机命名的文件中
- `generateRandomFilename(const std::string& extension)`: 生成随机文件名的辅助函数

## 文件结构

- `swap_and_save.cpp`: 包含所有功能的主C++源文件
- `swap_data_*.txt`: 程序运行后生成的随机命名文件，包含交换前后的值

## 编译和运行

```bash
g++ -o swap_and_save swap_and_save.cpp
./swap_and_save
```

## 示例输出

程序会为每对交换的变量生成一个随机命名的文件，内容格式如下：

```
交换前的值:
variable1: [原始值1]
variable2: [原始值2]

交换后的值:
variable1: [原始值2]
variable2: [原始值1]
```

## 支持的数据类型

该模板函数支持所有支持赋值操作的数据类型，包括但不限于：
- 整型 (int, long, etc.)
- 浮点型 (float, double)
- 字符串 (std::string)
- 用户自定义类型（如果支持赋值操作）