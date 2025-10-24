const { expect } = require('chai');
const { addNumbers, isPalindrome } = require('./testFunction');

describe('Test Suite for JavaScript Functions', function() {
    describe('addNumbers function', function() {
        it('should add two positive numbers correctly', function() {
            const result = addNumbers(2, 3);
            expect(result).to.equal(5);
        });

        it('should add two negative numbers correctly', function() {
            const result = addNumbers(-2, -3);
            expect(result).to.equal(-5);
        });

        it('should add a positive and negative number correctly', function() {
            const result = addNumbers(5, -3);
            expect(result).to.equal(2);
        });

        it('should handle decimal numbers', function() {
            const result = addNumbers(2.5, 3.7);
            expect(result).to.equal(6.2);
        });
    });

    describe('isPalindrome function', function() {
        it('should return true for a simple palindrome', function() {
            const result = isPalindrome('racecar');
            expect(result).to.be.true;
        });

        it('should return true for a palindrome with mixed case', function() {
            const result = isPalindrome('RaceCar');
            expect(result).to.be.true;
        });

        it('should return true for a palindrome with spaces and punctuation', function() {
            const result = isPalindrome('A man, a plan, a canal: Panama');
            expect(result).to.be.true;
        });

        it('should return false for a non-palindrome', function() {
            const result = isPalindrome('hello');
            expect(result).to.be.false;
        });

        it('should return true for a single character', function() {
            const result = isPalindrome('a');
            expect(result).to.be.true;
        });

        it('should return true for an empty string', function() {
            const result = isPalindrome('');
            expect(result).to.be.true;
        });
    });
});