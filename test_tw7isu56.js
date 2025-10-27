const { addNumbers } = require('./utils');
const assert = require('assert');

// Mocha test for the addNumbers function
describe('addNumbers', function() {
    it('should add two positive numbers correctly', function() {
        const result = addNumbers(2, 3);
        assert.strictEqual(result, 5);
    });

    it('should add two negative numbers correctly', function() {
        const result = addNumbers(-2, -3);
        assert.strictEqual(result, -5);
    });

    it('should add a positive and negative number correctly', function() {
        const result = addNumbers(5, -3);
        assert.strictEqual(result, 2);
    });

    it('should throw an error when first argument is not a number', function() {
        assert.throws(() => addNumbers('2', 3), { message: 'Both arguments must be numbers' });
    });

    it('should throw an error when second argument is not a number', function() {
        assert.throws(() => addNumbers(2, '3'), { message: 'Both arguments must be numbers' });
    });

    it('should handle decimal numbers correctly', function() {
        const result = addNumbers(2.5, 3.7);
        assert.strictEqual(result, 6.2);
    });
});