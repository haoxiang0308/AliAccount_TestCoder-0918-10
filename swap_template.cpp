#include <iostream>
#include <fstream>
#include <string>
#include <random>
#include <ctime>

// 模板函数：交换两个变量的值
template<typename T>
void swapValues(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

// 生成随机文件名
std::string generateRandomFilename(const std::string& extension = ".txt") {
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(100000, 999999); // 生成6位随机数
    
    std::time_t now = std::time(nullptr);
    std::string filename = "swap_result_" + std::to_string(now) + "_" + 
                          std::to_string(dis(gen)) + extension;
    
    return filename;
}

// 将交换后的值保存到随机命名的文件中
template<typename T>
std::string saveSwapResult(T& a, T& b, const std::string& variableNameA = "a", 
                          const std::string& variableNameB = "b") {
    // 交换值
    swapValues(a, b);
    
    // 生成随机文件名
    std::string filename = generateRandomFilename(".txt");
    
    // 保存到文件
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "Swap Result:\n";
        file << variableNameA << " = " << a << "\n";
        file << variableNameB << " = " << b << "\n";
        file.close();
        
        std::cout << "Values swapped and saved to file: " << filename << std::endl;
        return filename;
    } else {
        std::cerr << "Error: Could not open file for writing: " << filename << std::endl;
        return "";
    }
}

// 重载版本：不执行交换，只保存当前值
template<typename T>
std::string saveCurrentValues(const T& a, const T& b, const std::string& variableNameA = "a", 
                             const std::string& variableNameB = "b") {
    std::string filename = generateRandomFilename(".txt");
    
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "Current Values (before swap):\n";
        file << variableNameA << " = " << a << "\n";
        file << variableNameB << " = " << b << "\n";
        file.close();
        
        std::cout << "Current values saved to file: " << filename << std::endl;
        return filename;
    } else {
        std::cerr << "Error: Could not open file for writing: " << filename << std::endl;
        return "";
    }
}

int main() {
    // 示例：使用整数
    int x = 10, y = 20;
    std::cout << "Original values: x = " << x << ", y = " << y << std::endl;
    
    // 保存交换前的值
    saveCurrentValues(x, y, "x", "y");
    
    // 交换并保存结果
    std::string filename1 = saveSwapResult(x, y, "x", "y");
    
    std::cout << "After swap: x = " << x << ", y = " << y << std::endl;
    
    // 示例：使用浮点数
    double a = 3.14, b = 2.71;
    std::cout << "\nOriginal values: a = " << a << ", b = " << b << std::endl;
    
    // 保存交换前的值
    saveCurrentValues(a, b, "a", "b");
    
    // 交换并保存结果
    std::string filename2 = saveSwapResult(a, b, "a", "b");
    
    std::cout << "After swap: a = " << a << ", b = " << b << std::endl;
    
    // 示例：使用字符串
    std::string str1 = "Hello", str2 = "World";
    std::cout << "\nOriginal values: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    
    // 保存交换前的值
    saveCurrentValues(str1, str2, "str1", "str2");
    
    // 交换并保存结果
    std::string filename3 = saveSwapResult(str1, str2, "str1", "str2");
    
    std::cout << "After swap: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    
    return 0;
}