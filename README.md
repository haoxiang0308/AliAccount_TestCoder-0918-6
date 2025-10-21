# 偶数过滤器

这个JavaScript函数可以过滤数组中的偶数，并将结果保存到随机命名的文件中。

## 功能特点

- 过滤数组中的所有偶数
- 生成随机文件名以避免冲突
- 支持JSON和TXT两种输出格式
- 包含错误处理机制
- 可指定输出目录

## 使用方法

```javascript
const { filterAndSaveEvenNumbers } = require('./evenFilter');

// 基本用法 - 保存为JSON格式
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
const filePath = filterAndSaveEvenNumbers(numbers);

// 指定输出目录
const filePath = filterAndSaveEvenNumbers(numbers, './output');

// 指定文件格式
const filePath = filterAndSaveEvenNumbers(numbers, './', 'txt');
```

## 函数参数

- `arr` (Array): 输入的数字数组
- `outputDir` (String, 可选): 输出目录，默认为当前目录 './'
- `fileExtension` (String, 可选): 文件扩展名，默认为 'json'

## 输出

函数会返回生成文件的路径，并在控制台输出过滤结果信息。

## 示例

输入: `[1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 15, 20, 25, 30]`
输出文件内容 (JSON格式):
```json
[
  2,
  4,
  6,
  8,
  10,
  20,
  30
]
```

输出文件内容 (TXT格式):
```
2
4
6
8
10
20
30
```