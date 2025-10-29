#include <iostream>
#include <fstream>
#include <vector>
#include <algorithm>
#include <random>
#include <string>
#include <ctime>

std::string generateRandomFileName() {
    const std::string charset = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
    std::string fileName = "output_";
    
    // Use time as seed for random number generator
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(0, charset.size() - 1);
    
    // Generate a random string of 10 characters
    for (int i = 0; i < 10; ++i) {
        fileName += charset[dis(gen)];
    }
    
    fileName += ".txt";
    return fileName;
}

int findMaxInArray(const std::vector<int>& arr) {
    if (arr.empty()) {
        throw std::runtime_error("Array is empty!");
    }
    
    int maxVal = arr[0];
    for (size_t i = 1; i < arr.size(); ++i) {
        if (arr[i] > maxVal) {
            maxVal = arr[i];
        }
    }
    return maxVal;
}

int main() {
    // Example array - you can modify this as needed
    std::vector<int> numbers = {3, 7, 2, 9, 1, 15, 4, 8, 6, 12};
    
    try {
        int maxVal = findMaxInArray(numbers);
        
        std::string fileName = generateRandomFileName();
        
        std::ofstream file(fileName);
        if (!file.is_open()) {
            std::cerr << "Error: Could not create file " << fileName << std::endl;
            return 1;
        }
        
        file << "Maximum value in the array: " << maxVal << std::endl;
        file.close();
        
        std::cout << "Maximum value found: " << maxVal << std::endl;
        std::cout << "Result saved to file: " << fileName << std::endl;
        
    } catch (const std::exception& e) {
        std::cerr << "Error: " << e.what() << std::endl;
        return 1;
    }
    
    return 0;
}