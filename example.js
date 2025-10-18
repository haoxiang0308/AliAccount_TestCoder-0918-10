// 引入我们创建的函数
const { filterEvenNumbers, filterEvenNumbersAndSave } = require('./filterEvenNumbers');

// 示例1：只过滤偶数
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 15, 20, 25, 30];
console.log('原始数组:', numbers);

const evenNumbers = filterEvenNumbers(numbers);
console.log('偶数:', evenNumbers);

// 示例2：过滤偶数并保存到随机命名的文件
console.log('\n正在保存到随机命名的文件...');
const filePath = filterEvenNumbersAndSave(numbers, '/workspace');
console.log('数据已保存到文件:', filePath);