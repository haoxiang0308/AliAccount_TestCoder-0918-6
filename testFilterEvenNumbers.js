const { filterEvenNumbersAndSave } = require('./filterEvenNumbers');

console.log('=== 测试过滤偶数函数 ===');

// 测试用例1: 基本功能测试
console.log('\n测试1: 基本功能测试');
const numbers1 = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
filterEvenNumbersAndSave(numbers1);

// 测试用例2: 包含负数的数组
console.log('\n测试2: 包含负数的数组');
const numbers2 = [-4, -3, -2, -1, 0, 1, 2, 3, 4];
filterEvenNumbersAndSave(numbers2);

// 测试用例3: 包含非数字元素的数组
console.log('\n测试3: 包含非数字元素的数组');
const mixedArray = [1, 2, 'hello', 3, 4, null, 5, 6, undefined, 7, 8];
filterEvenNumbersAndSave(mixedArray);

// 测试用例4: 空数组
console.log('\n测试4: 空数组');
const emptyArray = [];
filterEvenNumbersAndSave(emptyArray);

// 测试用例5: 没有偶数的数组
console.log('\n测试5: 没有偶数的数组');
const oddNumbers = [1, 3, 5, 7, 9];
filterEvenNumbersAndSave(oddNumbers);

// 测试用例6: 指定保存目录
console.log('\n测试6: 指定保存目录');
const numbers3 = [10, 15, 20, 25, 30];
try {
    filterEvenNumbersAndSave(numbers3, './output');
} catch (error) {
    console.log('目录测试错误:', error.message);
}

console.log('\n=== 所有测试完成 ===');