// 测试作为模块导入的功能
const { filterEvenNumbers, filterEvenNumbersAndSave } = require('./filterEvenNumbers');

console.log('测试 filterEvenNumbers 函数:');

// 测试用例1
const testArray1 = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
const evenNumbers1 = filterEvenNumbers(testArray1);
console.log(`输入: [${testArray1.join(', ')}]`);
console.log(`输出: [${evenNumbers1.join(', ')}]`);

// 测试用例2
const testArray2 = [-4, -3, -2, -1, 0, 1, 2, 3, 4];
const evenNumbers2 = filterEvenNumbers(testArray2);
console.log(`\n输入: [${testArray2.join(', ')}]`);
console.log(`输出: [${evenNumbers2.join(', ')}]`);

// 测试用例3 - 包含非数字元素（应该抛出错误）
console.log('\n测试错误处理:');
try {
  const invalidArray = [1, 2, '3', 4, 5];
  filterEvenNumbers(invalidArray);
} catch (error) {
  console.log(`捕获到预期错误: ${error.message}`);
}

// 测试保存功能
console.log('\n测试保存功能:');
const savedFilePath = filterEvenNumbersAndSave([11, 12, 13, 14, 15, 16, 17, 18, 19, 20]);
console.log(`文件已保存到: ${savedFilePath}`);