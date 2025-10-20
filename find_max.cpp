#include <iostream>
#include <fstream>
#include <vector>
#include <algorithm>
#include <random>
#include <string>

int main() {
    // Define an array of integers
    std::vector<int> arr = {15, 3, 42, 7, 91, 2, 18, 55, 33, 8};
    
    // Find the maximum element
    int max_element = *std::max_element(arr.begin(), arr.end());
    
    // Generate a random filename
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(1000, 9999);
    
    int random_num = dis(gen);
    std::string filename = "max_result_" + std::to_string(random_num) + ".txt";
    
    // Write the maximum element to the file
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "Maximum number in the array: " << max_element << std::endl;
        file.close();
        std::cout << "Maximum number " << max_element << " saved to file: " << filename << std::endl;
    } else {
        std::cout << "Error: Could not open file for writing." << std::endl;
        return 1;
    }
    
    return 0;
}