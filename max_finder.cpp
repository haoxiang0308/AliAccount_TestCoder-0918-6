#include <iostream>
#include <vector>
#include <algorithm>
#include <random>
#include <string>
#include <fstream>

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

std::string generateRandomFileName() {
    // Генерируем случайное имя файла в формате "max_array_XXXX.cpp"
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(1000, 9999);
    
    int randomNum = dis(gen);
    return "max_array_" + std::to_string(randomNum) + ".cpp";
}

int main() {
    // Пример массива
    std::vector<int> numbers = {3, 7, 2, 9, 1, 5, 8, 6, 4};
    
    try {
        int maxVal = findMax(numbers);
        std::cout << "Maximum value in array: " << maxVal << std::endl;
        
        // Генерируем случайное имя файла
        std::string fileName = generateRandomFileName();
        
        // Создаем файл с программой, находящей максимальное значение
        std::ofstream file(fileName);
        file << "#include <iostream>" << std::endl;
        file << "#include <vector>" << std::endl;
        file << "#include <stdexcept>" << std::endl;
        file << std::endl;
        file << "int findMax(const std::vector<int>& arr) {" << std::endl;
        file << "    if (arr.empty()) {" << std::endl;
        file << "        throw std::runtime_error(\"Array is empty\");" << std::endl;
        file << "    }" << std::endl;
        file << "    " << std::endl;
        file << "    int max = arr[0];" << std::endl;
        file << "    for (size_t i = 1; i < arr.size(); ++i) {" << std::endl;
        file << "        if (arr[i] > max) {" << std::endl;
        file << "            max = arr[i];" << std::endl;
        file << "        }" << std::endl;
        file << "    }" << std::endl;
        file << "    return max;" << std::endl;
        file << "}" << std::endl;
        file << std::endl;
        file << "int main() {" << std::endl;
        file << "    // Пример массива" << std::endl;
        file << "    std::vector<int> numbers = {3, 7, 2, 9, 1, 5, 8, 6, 4};" << std::endl;
        file << std::endl;
        file << "    try {" << std::endl;
        file << "        int maxVal = findMax(numbers);" << std::endl;
        file << "        std::cout << \"Maximum value in array: \" << maxVal << std::endl;" << std::endl;
        file << "    } catch (const std::exception& e) {" << std::endl;
        file << "        std::cerr << \"Error: \" << e.what() << std::endl;" << std::endl;
        file << "    }" << std::endl;
        file << std::endl;
        file << "    return 0;" << std::endl;
        file << "}" << std::endl;
        file.close();
        
        std::cout << "Program saved to file: " << fileName << std::endl;
    } catch (const std::exception& e) {
        std::cerr << "Error: " << e.what() << std::endl;
    }
    
    return 0;
}