const { add } = require('./add');
const assert = require('assert');

describe('Add Function', function() {
  it('should add two positive numbers correctly', function() {
    const result = add(2, 3);
    assert.strictEqual(result, 5);
  });

  it('should add negative numbers correctly', function() {
    const result = add(-2, -3);
    assert.strictEqual(result, -5);
  });

  it('should add positive and negative numbers correctly', function() {
    const result = add(5, -3);
    assert.strictEqual(result, 2);
  });

  it('should handle zero correctly', function() {
    const result = add(0, 5);
    assert.strictEqual(result, 5);
  });
});