// JavaScript函数，用于过滤数组中的偶数
function filterEvenNumbers(arr) {
    if (!Array.isArray(arr)) {
        throw new Error('Input must be an array');
    }
    
    return arr.filter(num => {
        // 检查是否为数字且为偶数
        return typeof num === 'number' && Number.isInteger(num) && num % 2 === 0;
    });
}

// 导出函数以便在其他地方使用
module.exports = { filterEvenNumbers };