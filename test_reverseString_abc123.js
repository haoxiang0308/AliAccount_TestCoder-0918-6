const { reverseString } = require('./reverseString');
const assert = require('assert');

describe('Reverse String Function', function() {
  it('should reverse a simple string', function() {
    const result = reverseString('hello');
    assert.strictEqual(result, 'olleh');
  });

  it('should reverse a string with spaces', function() {
    const result = reverseString('hello world');
    assert.strictEqual(result, 'dlrow olleh');
  });

  it('should handle empty string', function() {
    const result = reverseString('');
    assert.strictEqual(result, '');
  });

  it('should handle single character', function() {
    const result = reverseString('a');
    assert.strictEqual(result, 'a');
  });
});