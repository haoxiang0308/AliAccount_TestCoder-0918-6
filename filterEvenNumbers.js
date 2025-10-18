// Function to filter even numbers from an array
function filterEvenNumbers(arr) {
  if (!Array.isArray(arr)) {
    throw new Error('Input must be an array');
  }
  return arr.filter(num => typeof num === 'number' && num % 2 === 0);
}

// Function to save filtered even numbers to a randomly named file
function saveEvenNumbersToFile(arr, prefix = 'evenNumbers') {
  const evenNumbers = filterEvenNumbers(arr);
  
  // Generate a random filename
  const randomSuffix = Math.random().toString(36).substring(2, 10);
  const fileName = `${prefix}_${randomSuffix}.json`;
  
  const fs = require('fs');
  
  try {
    fs.writeFileSync(fileName, JSON.stringify(evenNumbers, null, 2));
    console.log(`Even numbers saved to ${fileName}`);
    return fileName;
  } catch (error) {
    console.error('Error saving file:', error);
    throw error;
  }
}

// Example usage:
// const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
// saveEvenNumbersToFile(numbers);

module.exports = { filterEvenNumbers, saveEvenNumbersToFile };