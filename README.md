# C++ 模板交换函数

这个项目包含一个通用的C++模板函数，用于交换两个变量的值，并将结果保存到随机命名的文件中。

## 功能

- `swapValues<T>(T& a, T& b)`: 通用模板函数，交换两个相同类型的变量
- `generateRandomFileName()`: 生成随机文件名
- `saveSwapResultToFile<T>()`: 将交换后的值保存到随机命名的文件中

## 代码说明

```cpp
// 模板函数：交换两个变量的值
template<typename T>
void swapValues(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}
```

此函数使用模板，可以处理任何数据类型（int、double、string等）。

## 运行示例

程序演示了对整数、浮点数和字符串的交换操作，并为每个操作生成一个随机命名的文件。

## 编译和运行

```bash
g++ -o swap_template swap_template.cpp
./swap_template
```