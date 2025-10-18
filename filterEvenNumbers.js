const fs = require('fs');
const path = require('path');

/**
 * 过滤数组中的偶数
 * @param {number[]} array - 输入的数字数组
 * @returns {number[]} - 包含偶数的新数组
 */
function filterEvenNumbers(array) {
    if (!Array.isArray(array)) {
        throw new Error('输入必须是一个数组');
    }
    
    return array.filter(num => {
        // 检查是否为数字类型且为偶数
        return typeof num === 'number' && Number.isInteger(num) && num % 2 === 0;
    });
}

/**
 * 生成随机文件名
 * @param {string} extension - 文件扩展名，默认为 '.txt'
 * @returns {string} - 随机生成的文件名
 */
function generateRandomFileName(extension = '.txt') {
    const randomString = Math.random().toString(36).substring(2, 10);
    const timestamp = Date.now();
    return `${randomString}_${timestamp}${extension}`;
}

/**
 * 过滤数组中的偶数并保存到随机命名的文件中
 * @param {number[]} array - 输入的数字数组
 * @param {string} outputDir - 输出目录，默认为当前目录
 * @returns {string} - 生成的文件路径
 */
function filterEvenNumbersAndSave(array, outputDir = './') {
    try {
        const evenNumbers = filterEvenNumbers(array);
        const randomFileName = generateRandomFileName('.json');
        const filePath = path.join(outputDir, randomFileName);
        
        // 将偶数数组保存为JSON格式
        const dataToSave = {
            originalArray: array,
            evenNumbers: evenNumbers,
            count: evenNumbers.length
        };
        
        fs.writeFileSync(filePath, JSON.stringify(dataToSave, null, 2));
        console.log(`偶数过滤完成，结果已保存到: ${filePath}`);
        return filePath;
    } catch (error) {
        console.error('保存文件时发生错误:', error.message);
        throw error;
    }
}

// 示例用法
if (require.main === module) {
    const testArray = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12];
    console.log('原始数组:', testArray);
    
    const evenNumbers = filterEvenNumbers(testArray);
    console.log('偶数:', evenNumbers);
    
    const savedFilePath = filterEvenNumbersAndSave(testArray, '/workspace');
    console.log('文件已保存至:', savedFilePath);
}

module.exports = {
    filterEvenNumbers,
    filterEvenNumbersAndSave,
    generateRandomFileName
};