const fs = require('fs');
const path = require('path');

/**
 * 过滤数组中的偶数并保存到随机命名的文件中
 * @param {number[]} arr - 输入的数字数组
 * @param {string} [outputDir='./'] - 输出目录，默认为当前目录
 * @param {string} [fileExtension='json'] - 文件扩展名，默认为json
 * @returns {string} - 生成的文件路径
 */
function filterAndSaveEvenNumbers(arr, outputDir = './', fileExtension = 'json') {
  try {
    // 验证输入参数
    if (!Array.isArray(arr)) {
      throw new Error('第一个参数必须是数组');
    }
    
    // 过滤出偶数
    const evenNumbers = arr.filter(num => {
      return typeof num === 'number' && num % 2 === 0;
    });
    
    // 生成随机文件名
    const randomFileName = `even_numbers_${Date.now()}_${Math.floor(Math.random() * 10000)}.${fileExtension}`;
    const filePath = path.join(outputDir, randomFileName);
    
    // 根据文件类型选择保存格式
    let dataToWrite;
    if (fileExtension.toLowerCase() === 'json') {
      dataToWrite = JSON.stringify(evenNumbers, null, 2);
    } else if (fileExtension.toLowerCase() === 'txt') {
      dataToWrite = evenNumbers.join('\n');
    } else {
      dataToWrite = JSON.stringify(evenNumbers, null, 2); // 默认使用JSON格式
    }
    
    // 将偶数数组写入文件
    fs.writeFileSync(filePath, dataToWrite);
    
    console.log(`偶数已过滤并保存到文件: ${filePath}`);
    console.log(`共找到 ${evenNumbers.length} 个偶数: [${evenNumbers.join(', ')}]`);
    
    return filePath;
  } catch (error) {
    console.error('处理过程中发生错误:', error.message);
    throw error;
  }
}

// 示例使用
console.log('=== 偶数过滤器示例 ===');
const testArray = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 15, 20, 25, 30];
const savedFilePath = filterAndSaveEvenNumbers(testArray);

// 使用不同文件扩展名的示例
console.log('\n=== 使用TXT格式 ===');
const savedTxtPath = filterAndSaveEvenNumbers(testArray, './', 'txt');

// 导出函数以供其他模块使用
module.exports = { filterAndSaveEvenNumbers };