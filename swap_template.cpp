#include <iostream>
#include <fstream>
#include <string>
#include <random>
#include <sstream>

// 模板函数：交换两个变量的值
template<typename T>
void swapValues(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

// 生成随机文件名
std::string generateRandomFileName(const std::string& extension = ".txt") {
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(0, 999999);
    
    std::ostringstream oss;
    oss << "random_file_" << dis(gen) << extension;
    return oss.str();
}

// 将交换后的值保存到随机命名的文件中
template<typename T>
void saveSwappedValuesToFile(T& a, T& b, const std::string& description = "") {
    // 先交换值
    swapValues(a, b);
    
    // 生成随机文件名
    std::string filename = generateRandomFileName(".txt");
    
    // 将交换后的值保存到文件
    std::ofstream file(filename);
    if (file.is_open()) {
        if (!description.empty()) {
            file << description << std::endl;
        }
        file << "After swap:" << std::endl;
        file << "Value 1: " << a << std::endl;
        file << "Value 2: " << b << std::endl;
        file.close();
        std::cout << "Values saved to file: " << filename << std::endl;
    } else {
        std::cerr << "Unable to open file: " << filename << std::endl;
    }
}

int main() {
    // 示例1：交换整数
    int x = 10, y = 20;
    std::cout << "Before swap - x: " << x << ", y: " << y << std::endl;
    saveSwappedValuesToFile(x, y, "Integer swap example");
    std::cout << "After function call - x: " << x << ", y: " << y << std::endl;
    
    std::cout << std::endl;
    
    // 示例2：交换浮点数
    double a = 3.14, b = 2.71;
    std::cout << "Before swap - a: " << a << ", b: " << b << std::endl;
    saveSwappedValuesToFile(a, b, "Double swap example");
    std::cout << "After function call - a: " << a << ", b: " << b << std::endl;
    
    std::cout << std::endl;
    
    // 示例3：交换字符串
    std::string str1 = "Hello", str2 = "World";
    std::cout << "Before swap - str1: " << str1 << ", str2: " << str2 << std::endl;
    saveSwappedValuesToFile(str1, str2, "String swap example");
    std::cout << "After function call - str1: " << str1 << ", str2: " << str2 << std::endl;
    
    return 0;
}