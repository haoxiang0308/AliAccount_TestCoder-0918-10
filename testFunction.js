/**
 * A simple function that adds two numbers
 * @param {number} a - First number
 * @param {number} b - Second number
 * @returns {number} Sum of a and b
 */
function addNumbers(a, b) {
    return a + b;
}

/**
 * A function that checks if a string is palindrome
 * @param {string} str - Input string
 * @returns {boolean} True if the string is palindrome, false otherwise
 */
function isPalindrome(str) {
    const cleanedStr = str.toLowerCase().replace(/[^a-z0-9]/g, '');
    return cleanedStr === cleanedStr.split('').reverse().join('');
}

module.exports = { addNumbers, isPalindrome };