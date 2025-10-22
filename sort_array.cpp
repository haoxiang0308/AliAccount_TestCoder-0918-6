#include <iostream>
#include <algorithm>
#include <vector>

void printArray(const std::vector<int>& arr) {
    for (int i = 0; i < arr.size(); i++) {
        std::cout << arr[i];
        if (i < arr.size() - 1) std::cout << " ";
    }
    std::cout << std::endl;
}

int main() {
    // Example array to sort
    std::vector<int> arr = {64, 34, 25, 12, 22, 11, 90, 88, 76, 50, 42};
    
    std::cout << "Original array: ";
    printArray(arr);
    
    // Sort the array in ascending order
    std::sort(arr.begin(), arr.end());
    
    std::cout << "Sorted array in ascending order: ";
    printArray(arr);
    
    // Allow user to input their own array
    int size;
    std::cout << "\nEnter the size of your array: ";
    std::cin >> size;
    
    std::vector<int> userArr(size);
    std::cout << "Enter " << size << " integers: ";
    for (int i = 0; i < size; i++) {
        std::cin >> userArr[i];
    }
    
    std::cout << "Your original array: ";
    printArray(userArr);
    
    // Sort the user's array
    std::sort(userArr.begin(), userArr.end());
    
    std::cout << "Your sorted array in ascending order: ";
    printArray(userArr);
    
    return 0;
}