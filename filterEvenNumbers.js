const fs = require('fs');
const path = require('path');

/**
 * 过滤数组中的偶数
 * @param {number[]} array - 输入的数字数组
 * @returns {number[]} - 返回包含偶数的新数组
 */
function filterEvenNumbers(array) {
  if (!Array.isArray(array)) {
    throw new Error('输入必须是一个数组');
  }
  
  return array.filter(num => {
    if (typeof num !== 'number' || !Number.isInteger(num)) {
      throw new Error('数组中必须只包含整数');
    }
    return num % 2 === 0;
  });
}

/**
 * 生成随机文件名
 * @param {string} extension - 文件扩展名，默认为 '.txt'
 * @returns {string} - 随机文件名
 */
function generateRandomFileName(extension = '.txt') {
  const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
  let result = '';
  for (let i = 0; i < 10; i++) {
    result += chars.charAt(Math.floor(Math.random() * chars.length));
  }
  return result + extension;
}

/**
 * 将过滤后的偶数数组保存到随机命名的文件中
 * @param {number[]} array - 输入的数字数组
 * @param {string} outputDir - 输出目录，默认为当前目录
 * @returns {string} - 返回生成的文件路径
 */
function filterEvenNumbersAndSave(array, outputDir = './') {
  const evenNumbers = filterEvenNumbers(array);
  const randomFileName = generateRandomFileName('.json');
  const filePath = path.join(outputDir, randomFileName);
  
  // 将偶数数组保存为JSON格式
  fs.writeFileSync(filePath, JSON.stringify(evenNumbers, null, 2));
  
  console.log(`偶数过滤完成，结果已保存到: ${filePath}`);
  console.log(`原数组: [${array.join(', ')}]`);
  console.log(`偶数数组: [${evenNumbers.join(', ')}]`);
  
  return filePath;
}

// 示例用法
if (require.main === module) {
  // 示例数据
  const sampleArray = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15];
  
  try {
    const savedFilePath = filterEvenNumbersAndSave(sampleArray, './');
    console.log(`文件已成功保存: ${savedFilePath}`);
  } catch (error) {
    console.error('发生错误:', error.message);
  }
}

module.exports = {
  filterEvenNumbers,
  filterEvenNumbersAndSave,
  generateRandomFileName
};