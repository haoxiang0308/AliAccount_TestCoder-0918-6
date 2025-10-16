# 过滤偶数并保存到文件

这个JavaScript函数可以过滤数组中的偶数并将其保存到一个随机命名的文件中。

## 功能特点

- 过滤数组中的偶数
- 支持负数和零
- 仅处理数字类型的元素
- 生成随机文件名以避免冲突
- 支持指定保存目录
- 自动创建不存在的目录

## 函数签名

```javascript
filterEvenNumbersAndSave(array, directory = "./")
```

### 参数

- `array`: 要过滤的数组（必需）
- `directory`: 保存文件的目录（可选，默认为 "./"）

### 返回值

返回保存文件的路径字符串

## 使用示例

```javascript
const { filterEvenNumbersAndSave } = require('./filterEvenNumbers');

// 基本用法
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
const savedFilePath = filterEvenNumbersAndSave(numbers);
console.log(`文件保存路径: ${savedFilePath}`);

// 指定保存目录
const savedFilePath2 = filterEvenNumbersAndSave(numbers, './output');
```

## 输出格式

函数会将过滤出的偶数以JSON格式保存到文件中，例如：

```json
[
  2,
  4,
  6,
  8,
  10
]
```

## 错误处理

- 如果传入的不是数组，函数会抛出错误
- 如果写入文件失败，函数会抛出错误并显示详细信息