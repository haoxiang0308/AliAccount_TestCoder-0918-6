/**
 * 过滤数组中的偶数并保存到随机命名的文件中
 * @param {number[]} array - 输入的数字数组
 * @param {string} [directory="./"] - 保存文件的目录（可选）
 * @returns {string} 返回保存文件的路径
 */
function filterEvenNumbersAndSave(array, directory = "./") {
    // 验证输入参数
    if (!Array.isArray(array)) {
        throw new Error("第一个参数必须是数组");
    }

    // 过滤偶数（只保留类型为数字且为偶数的元素）
    const evenNumbers = array.filter(num => typeof num === 'number' && num % 2 === 0);

    // 生成随机文件名（使用时间戳和随机数确保唯一性）
    const randomFileName = `even_numbers_${Date.now()}_${Math.floor(Math.random() * 10000)}.json`;
    const filePath = `${directory}/${randomFileName}`.replace(/\/\//g, '/'); // 防止双斜杠

    // 将偶数数组转换为JSON字符串
    const jsonString = JSON.stringify(evenNumbers, null, 2);

    // 使用Node.js的fs模块写入文件
    const fs = require('fs');
    
    try {
        // 确保目录存在
        const path = require('path');
        const dirPath = path.dirname(filePath);
        if (!fs.existsSync(dirPath)) {
            fs.mkdirSync(dirPath, { recursive: true });
        }
        
        fs.writeFileSync(filePath, jsonString, 'utf8');
        console.log(`偶数数组已保存到文件: ${filePath}`);
        console.log(`过滤出 ${evenNumbers.length} 个偶数: [${evenNumbers.join(', ')}]`);
        return filePath;
    } catch (error) {
        console.error('保存文件时出错:', error);
        throw error;
    }
}

module.exports = { filterEvenNumbersAndSave };