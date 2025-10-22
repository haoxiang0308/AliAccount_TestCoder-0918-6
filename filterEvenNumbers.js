const fs = require('fs');
const path = require('path');

/**
 * 过滤数组中的偶数
 * @param {number[]} arr - 输入的数字数组
 * @returns {number[]} - 返回包含偶数的新数组
 */
function filterEvenNumbers(arr) {
  return arr.filter(num => num % 2 === 0);
}

/**
 * 将过滤后的偶数数组保存到随机命名的文件中
 * @param {number[]} arr - 输入的数字数组
 * @param {string} [directory='/workspace'] - 文件保存的目录
 * @returns {string} - 返回生成的文件路径
 */
function saveEvenNumbersToFile(arr, directory = '/workspace') {
  const evenNumbers = filterEvenNumbers(arr);
  
  // 生成随机文件名
  const randomFileName = `even_numbers_${Date.now()}_${Math.floor(Math.random() * 10000)}.json`;
  const filePath = path.join(directory, randomFileName);
  
  // 将偶数数组写入文件
  fs.writeFileSync(filePath, JSON.stringify(evenNumbers, null, 2));
  
  console.log(`偶数数组已保存到文件: ${filePath}`);
  console.log(`过滤出的偶数: [${evenNumbers.join(', ')}]`);
  
  return filePath;
}

// 示例用法
const sampleArray = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15];
const savedFilePath = saveEvenNumbersToFile(sampleArray);

module.exports = {
  filterEvenNumbers,
  saveEvenNumbersToFile
};