const fs = require('fs');
const path = require('path');

/**
 * 过滤数组中的偶数并保存到随机命名的文件中
 * @param {number[]} array - 输入的数字数组
 * @param {string} outputDir - 输出目录，默认为当前目录
 * @returns {string} - 生成的文件路径
 */
function filterAndSaveEvenNumbers(array, outputDir = './') {
  // 验证输入
  if (!Array.isArray(array)) {
    throw new Error('输入必须是一个数组');
  }

  // 过滤偶数
  const evenNumbers = array.filter(num => typeof num === 'number' && num % 2 === 0);
  
  // 生成随机文件名
  const randomFileName = `even_numbers_${Date.now()}_${Math.floor(Math.random() * 10000)}.json`;
  const filePath = path.join(outputDir, randomFileName);
  
  // 创建输出目录（如果不存在）
  if (!fs.existsSync(outputDir)) {
    fs.mkdirSync(outputDir, { recursive: true });
  }
  
  // 将偶数数组写入文件
  fs.writeFileSync(filePath, JSON.stringify(evenNumbers, null, 2));
  
  console.log(`偶数已过滤并保存到文件: ${filePath}`);
  console.log(`过滤出的偶数: [${evenNumbers.join(', ')}]`);
  
  return filePath;
}

// 示例用法
const testArray = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12];
const savedFilePath = filterAndSaveEvenNumbers(testArray);

module.exports = { filterAndSaveEvenNumbers };