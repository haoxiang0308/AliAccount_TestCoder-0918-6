// test_a36dqywho.js - Mocha test for the add function
const assert = require('assert');
const { add } = require('./utils.js');

describe('add function', () => {
  it('should add two positive numbers correctly', () => {
    assert.strictEqual(add(2, 3), 5);
  });

  it('should add two negative numbers correctly', () => {
    assert.strictEqual(add(-2, -3), -5);
  });

  it('should add a positive and a negative number correctly', () => {
    assert.strictEqual(add(5, -3), 2);
  });

  it('should throw an error if the first argument is not a number', () => {
    assert.throws(() => add('a', 3), Error);
  });

  it('should throw an error if the second argument is not a number', () => {
    assert.throws(() => add(3, null), Error);
  });
});