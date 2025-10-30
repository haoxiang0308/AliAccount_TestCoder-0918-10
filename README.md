# 偶数过滤器

这个JavaScript模块提供了一个函数，用于过滤数组中的偶数，并将结果保存到一个随机命名的文件中。

## 功能

- `filterEvenNumbers(array)`: 从输入数组中过滤出偶数
- `filterEvenNumbersAndSave(array, outputDir)`: 过滤偶数并保存到随机命名的JSON文件中
- `generateRandomFileName(extension)`: 生成随机文件名

## 使用方法

### 直接运行脚本

```bash
node filterEvenNumbers.js
```

这将使用示例数组 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15] 进行演示。

### 作为模块导入

```javascript
const { filterEvenNumbersAndSave } = require('./filterEvenNumbers');

// 示例用法
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
const savedFilePath = filterEvenNumbersAndSave(numbers, './output');
console.log(`结果已保存到: ${savedFilePath}`);
```

## 特点

- 输入验证：确保输入是数字数组
- 错误处理：对无效输入抛出适当的错误
- 随机文件命名：生成唯一的文件名避免冲突
- JSON格式输出：保存结果为结构化的JSON格式
- 支持自定义输出目录

## 示例输出

输入: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15]
输出: [2, 4, 6, 8, 10, 12, 14]