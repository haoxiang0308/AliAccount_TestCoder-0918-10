const fs = require('fs');
const { filterEvenNumbers } = require('./filterEvenNumbers');

// 生成随机文件名的函数
function generateRandomFileName(extension = '.json') {
    const characters = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
    let result = '';
    const charactersLength = characters.length;
    
    // 生成一个8-12位的随机字符串
    const fileNameLength = Math.floor(Math.random() * 5) + 8; // 8-12位长度
    
    for (let i = 0; i < fileNameLength; i++) {
        result += characters.charAt(Math.floor(Math.random() * charactersLength));
    }
    
    return result + extension;
}

// 将过滤后的偶数数组保存到随机命名的文件中
function saveFilteredEvensToFile(arr, outputDir = './') {
    try {
        // 过滤偶数
        const evenNumbers = filterEvenNumbers(arr);
        
        // 生成随机文件名
        const randomFileName = generateRandomFileName('.json');
        const filePath = outputDir + randomFileName;
        
        // 将偶数数组转换为JSON并写入文件
        const jsonData = JSON.stringify(evenNumbers, null, 2);
        fs.writeFileSync(filePath, jsonData);
        
        console.log(`Filtered even numbers saved to: ${filePath}`);
        return filePath;
    } catch (error) {
        console.error('Error saving filtered even numbers to file:', error);
        throw error;
    }
}

// 示例用法
if (require.main === module) {
    // 示例数组
    const sampleArray = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15];
    
    console.log('Original array:', sampleArray);
    
    // 过滤偶数并保存到随机命名的文件
    const savedFilePath = saveFilteredEvensToFile(sampleArray);
    
    console.log('Even numbers:', filterEvenNumbers(sampleArray));
}

// 导出函数
module.exports = { saveFilteredEvensToFile, generateRandomFileName, filterEvenNumbers };