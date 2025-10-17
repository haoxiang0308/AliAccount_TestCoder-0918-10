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
std::string generateRandomFilename(const std::string& extension = ".txt") {
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(100000, 999999); // 生成6位随机数
    
    std::stringstream ss;
    ss << "swap_result_" << dis(gen) << extension;
    return ss.str();
}

// 模板函数：将交换后的值保存到随机命名的文件中
template<typename T>
void saveSwapToFile(T& a, T& b, const std::string& filename) {
    // 先交换值
    swapValues(a, b);
    
    // 将结果保存到文件
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "After swap:" << std::endl;
        file << "First value: " << a << std::endl;
        file << "Second value: " << b << std::endl;
        file.close();
        std::cout << "Values swapped and saved to file: " << filename << std::endl;
    } else {
        std::cerr << "Unable to open file: " << filename << std::endl;
    }
}

// 重载版本：如果不想在保存前交换，只是保存当前值
template<typename T>
void saveCurrentValuesToFile(const T& a, const T& b, const std::string& filename) {
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "Current values:" << std::endl;
        file << "First value: " << a << std::endl;
        file << "Second value: " << b << std::endl;
        file.close();
        std::cout << "Current values saved to file: " << filename << std::endl;
    } else {
        std::cerr << "Unable to open file: " << filename << std::endl;
    }
}

int main() {
    // 示例：交换整数
    int x = 10, y = 20;
    std::cout << "Before swap - x: " << x << ", y: " << y << std::endl;
    
    std::string filename1 = generateRandomFilename(".txt");
    saveSwapToFile(x, y, filename1);
    
    std::cout << "After function call - x: " << x << ", y: " << y << std::endl << std::endl;
    
    // 示例：交换浮点数
    double a = 3.14, b = 2.71;
    std::cout << "Before swap - a: " << a << ", b: " << b << std::endl;
    
    std::string filename2 = generateRandomFilename(".txt");
    saveSwapToFile(a, b, filename2);
    
    std::cout << "After function call - a: " << a << ", b: " << b << std::endl << std::endl;
    
    // 示例：交换字符串
    std::string str1 = "Hello", str2 = "World";
    std::cout << "Before swap - str1: " << str1 << ", str2: " << str2 << std::endl;
    
    std::string filename3 = generateRandomFilename(".txt");
    saveSwapToFile(str1, str2, filename3);
    
    std::cout << "After function call - str1: " << str1 << ", str2: " << str2 << std::endl;
    
    return 0;
}