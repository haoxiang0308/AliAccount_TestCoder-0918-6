#include <iostream>
#include <fstream>
#include <string>
#include <random>
#include <chrono>

// 模板函数：交换两个变量的值
template<typename T>
void swap_values(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

// 生成随机文件名
std::string generate_random_filename(const std::string& extension = ".txt") {
    // 使用当前时间作为随机种子
    auto seed = std::chrono::high_resolution_clock::now().time_since_epoch().count();
    std::mt19937 gen(seed);
    std::uniform_int_distribution<> dis(0, 999999); // 生成0到999999之间的随机数
    
    int random_num = dis(gen);
    return "swap_result_" + std::to_string(random_num) + extension;
}

// 将交换后的值保存到随机命名的文件中
template<typename T>
void save_swap_result(T& a, T& b, const std::string& filename) {
    // 先交换值
    swap_values(a, b);
    
    // 保存到文件
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "After swap:\n";
        file << "Value 1: " << a << "\n";
        file << "Value 2: " << b << "\n";
        file.close();
        std::cout << "Values saved to file: " << filename << std::endl;
    } else {
        std::cerr << "Unable to open file: " << filename << std::endl;
    }
}

// 演示函数
int main() {
    // 测试整数
    int int_a = 10, int_b = 20;
    std::cout << "Before swap (integers): a=" << int_a << ", b=" << int_b << std::endl;
    
    std::string int_filename = generate_random_filename(".txt");
    save_swap_result(int_a, int_b, int_filename);
    std::cout << "After swap (integers): a=" << int_a << ", b=" << int_b << std::endl << std::endl;
    
    // 测试浮点数
    double double_a = 3.14, double_b = 2.71;
    std::cout << "Before swap (doubles): a=" << double_a << ", b=" << double_b << std::endl;
    
    std::string double_filename = generate_random_filename(".txt");
    save_swap_result(double_a, double_b, double_filename);
    std::cout << "After swap (doubles): a=" << double_a << ", b=" << double_b << std::endl << std::endl;
    
    // 测试字符串
    std::string str_a = "Hello", str_b = "World";
    std::cout << "Before swap (strings): a=" << str_a << ", b=" << str_b << std::endl;
    
    std::string str_filename = generate_random_filename(".txt");
    save_swap_result(str_a, str_b, str_filename);
    std::cout << "After swap (strings): a=" << str_a << ", b=" << str_b << std::endl << std::endl;
    
    return 0;
}