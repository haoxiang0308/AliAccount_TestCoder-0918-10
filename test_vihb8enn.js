const { expect } = require('chai');
const { addNumbers, isEven } = require('./utils');

describe('Utility Functions', () => {
  describe('addNumbers', () => {
    it('should add two positive numbers correctly', () => {
      const result = addNumbers(2, 3);
      expect(result).to.equal(5);
    });

    it('should add two negative numbers correctly', () => {
      const result = addNumbers(-2, -3);
      expect(result).to.equal(-5);
    });

    it('should add a positive and negative number correctly', () => {
      const result = addNumbers(5, -3);
      expect(result).to.equal(2);
    });

    it('should throw an error when first argument is not a number', () => {
      expect(() => addNumbers('2', 3)).to.throw('Both arguments must be numbers');
    });

    it('should throw an error when second argument is not a number', () => {
      expect(() => addNumbers(2, '3')).to.throw('Both arguments must be numbers');
    });
  });

  describe('isEven', () => {
    it('should return true for even numbers', () => {
      expect(isEven(4)).to.be.true;
      expect(isEven(0)).to.be.true;
      expect(isEven(-2)).to.be.true;
    });

    it('should return false for odd numbers', () => {
      expect(isEven(3)).to.be.false;
      expect(isEven(-1)).to.be.false;
      expect(isEven(7)).to.be.false;
    });

    it('should throw an error when argument is not a number', () => {
      expect(() => isEven('4')).to.throw('Argument must be a number');
    });
  });
});