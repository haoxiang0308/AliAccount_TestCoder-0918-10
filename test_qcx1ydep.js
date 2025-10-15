const assert = require('assert');
const calculateSum = require('./calculateSum');

describe('calculateSum Function', function() {
    it('should return the sum of two positive numbers', function() {
        const result = calculateSum(2, 3);
        assert.strictEqual(result, 5);
    });

    it('should return the sum of two negative numbers', function() {
        const result = calculateSum(-2, -3);
        assert.strictEqual(result, -5);
    });

    it('should return the sum of a positive and negative number', function() {
        const result = calculateSum(5, -3);
        assert.strictEqual(result, 2);
    });

    it('should return the sum when one number is zero', function() {
        const result = calculateSum(0, 7);
        assert.strictEqual(result, 7);
    });

    it('should handle decimal numbers correctly', function() {
        const result = calculateSum(2.5, 3.7);
        assert.strictEqual(result, 6.2);
    });
});