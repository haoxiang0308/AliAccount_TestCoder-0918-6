#include <iostream>
#include <vector>
#include <algorithm>
#include <random>
#include <ctime>

int main() {
    // Инициализируем массив случайными числами для демонстрации
    const int size = 10;
    std::vector<int> arr(size);
    
    // Используем генератор случайных чисел
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(1, 100);
    
    for (int i = 0; i < size; ++i) {
        arr[i] = dis(gen);
    }
    
    // Выводим массив для проверки
    std::cout << "Массив: ";
    for (int num : arr) {
        std::cout << num << " ";
    }
    std::cout << std::endl;
    
    // Находим максимальное значение
    int max_element = *std::max_element(arr.begin(), arr.end());
    
    std::cout << "Максимальный элемент: " << max_element << std::endl;
    
    return 0;
}