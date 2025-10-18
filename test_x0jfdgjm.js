const { expect } = require('chai');
const { addNumbers, isEven } = require('./sample_function');

describe('Sample Function Tests', function() {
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

    describe('isEven function', function() {
        it('should return true for even numbers', function() {
            const result = isEven(4);
            expect(result).to.be.true;
        });

        it('should return false for odd numbers', function() {
            const result = isEven(5);
            expect(result).to.be.false;
        });

        it('should return true for zero', function() {
            const result = isEven(0);
            expect(result).to.be.true;
        });

        it('should return true for negative even numbers', function() {
            const result = isEven(-4);
            expect(result).to.be.true;
        });

        it('should return false for negative odd numbers', function() {
            const result = isEven(-3);
            expect(result).to.be.false;
        });
    });
});