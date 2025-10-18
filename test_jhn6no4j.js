const { calculateSum } = require('./calculateSum');

// Using Chai for assertions
const { expect } = require('chai');

describe('calculateSum function', function() {
    it('should return the sum of two positive numbers', function() {
        const result = calculateSum(2, 3);
        expect(result).to.equal(5);
    });

    it('should return the sum of two negative numbers', function() {
        const result = calculateSum(-2, -3);
        expect(result).to.equal(-5);
    });

    it('should return the sum of a positive and negative number', function() {
        const result = calculateSum(5, -3);
        expect(result).to.equal(2);
    });

    it('should return the sum when one number is zero', function() {
        const result = calculateSum(0, 7);
        expect(result).to.equal(7);
    });

    it('should return zero when both numbers are zero', function() {
        const result = calculateSum(0, 0);
        expect(result).to.equal(0);
    });
});