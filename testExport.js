// 测试导出功能
const { filterAndSaveEvenNumbers } = require('./evenFilter');

console.log('测试导出的函数...');

// 测试数据
const testData = [11, 12, 13, 14, 15, 16, 17, 18, 19, 20];

// 使用导出的函数
const resultPath = filterAndSaveEvenNumbers(testData, './', 'json');
console.log(`函数调用成功，结果保存在: ${resultPath}`);