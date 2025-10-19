const { expect } = require('chai');
const { add, multiply } = require('./math_utils');

describe('Math Utility Functions', () => {
  describe('add()', () => {
    it('should correctly add two positive numbers', () => {
      const result = add(2, 3);
      expect(result).to.equal(5);
    });

    it('should correctly add a positive and negative number', () => {
      const result = add(5, -2);
      expect(result).to.equal(3);
    });

    it('should correctly add two negative numbers', () => {
      const result = add(-3, -4);
      expect(result).to.equal(-7);
    });

    it('should throw an error when first argument is not a number', () => {
      expect(() => add('not a number', 5)).to.throw('Both arguments must be numbers');
    });

    it('should throw an error when second argument is not a number', () => {
      expect(() => add(5, null)).to.throw('Both arguments must be numbers');
    });
  });

  describe('multiply()', () => {
    it('should correctly multiply two positive numbers', () => {
      const result = multiply(3, 4);
      expect(result).to.equal(12);
    });

    it('should correctly multiply a positive and negative number', () => {
      const result = multiply(5, -2);
      expect(result).to.equal(-10);
    });

    it('should correctly multiply two negative numbers', () => {
      const result = multiply(-3, -4);
      expect(result).to.equal(12);
    });

    it('should throw an error when either argument is not a number', () => {
      expect(() => multiply('string', 5)).to.throw('Both arguments must be numbers');
      expect(() => multiply(5, {})).to.throw('Both arguments must be numbers');
    });
  });
});