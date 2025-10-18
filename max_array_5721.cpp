#include <iostream>
#include <vector>
#include <stdexcept>

int findMax(const std::vector<int>& arr) {
    if (arr.empty()) {
        throw std::runtime_error("Array is empty");
    }
    
    int max = arr[0];
    for (size_t i = 1; i < arr.size(); ++i) {
        if (arr[i] > max) {
            max = arr[i];
        }
    }
    return max;
}

int main() {
    // Пример массива
    std::vector<int> numbers = {3, 7, 2, 9, 1, 5, 8, 6, 4};

    try {
        int maxVal = findMax(numbers);
        std::cout << "Maximum value in array: " << maxVal << std::endl;
    } catch (const std::exception& e) {
        std::cerr << "Error: " << e.what() << std::endl;
    }

    return 0;
}
