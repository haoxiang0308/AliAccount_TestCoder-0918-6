#include <iostream>
#include <fstream>
#include <vector>
#include <algorithm>
#include <random>
#include <string>
#include <ctime>

// Function to generate a random filename
std::string generateRandomFilename() {
    const std::string characters = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
    std::string filename = "result_";
    
    // Use current time as seed
    std::srand(static_cast<unsigned int>(std::time(nullptr)));
    
    // Generate 10 random characters
    for (int i = 0; i < 10; ++i) {
        filename += characters[std::rand() % characters.length()];
    }
    
    filename += ".txt";
    return filename;
}

int main() {
    // Example array - in a real application you might read this from input
    std::vector<int> arr = {3, 7, 2, 9, 1, 5, 8, 4, 6, 10, -2, 15, 12};
    
    // Find the maximum element
    if (arr.empty()) {
        std::cout << "Array is empty!" << std::endl;
        return 1;
    }
    
    int maxElement = *std::max_element(arr.begin(), arr.end());
    
    // Generate a random filename
    std::string filename = generateRandomFilename();
    
    // Write the maximum element to the file
    std::ofstream outFile(filename);
    if (outFile.is_open()) {
        outFile << "Maximum element in the array: " << maxElement << std::endl;
        outFile.close();
        std::cout << "Maximum element " << maxElement << " found and saved to " << filename << std::endl;
    } else {
        std::cout << "Could not open file for writing!" << std::endl;
        return 1;
    }
    
    return 0;
}