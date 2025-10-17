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
std::string generateRandomFileName(const std::string& extension = ".txt") {
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(100000, 999999); // 生成6位随机数
    
    std::ostringstream oss;
    oss << "swap_output_" << dis(gen) << extension;
    return oss.str();
}

// 将交换后的值保存到随机命名的文件中
template<typename T>
void saveSwapToFile(T& a, T& b, const std::string& description = "") {
    // 首先执行交换
    swapValues(a, b);
    
    // 生成随机文件名
    std::string filename = generateRandomFileName(".txt");
    
    // 打开文件并写入结果
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "Swap Operation Result:\n";
        if (!description.empty()) {
            file << "Description: " << description << "\n";
        }
        file << "Value 1: " << a << "\n";
        file << "Value 2: " << b << "\n";
        file.close();
        std::cout << "Values swapped and saved to file: " << filename << std::endl;
    } else {
        std::cerr << "Unable to create file: " << filename << std::endl;
    }
}

// 示例用法
int main() {
    // 测试整数交换
    int x = 10, y = 20;
    std::cout << "Before swap - x: " << x << ", y: " << y << std::endl;
    saveSwapToFile(x, y, "Integer swap example");
    std::cout << "After swap in function - x: " << x << ", y: " << y << std::endl;
    
    std::cout << std::endl;
    
    // 测试字符串交换
    std::string str1 = "Hello", str2 = "World";
    std::cout << "Before swap - str1: " << str1 << ", str2: " << str2 << std::endl;
    saveSwapToFile(str1, str2, "String swap example");
    std::cout << "After swap in function - str1: " << str1 << ", str2: " << str2 << std::endl;
    
    std::cout << std::endl;
    
    // 测试浮点数交换
    double d1 = 3.14, d2 = 2.71;
    std::cout << "Before swap - d1: " << d1 << ", d2: " << d2 << std::endl;
    saveSwapToFile(d1, d2, "Double swap example");
    std::cout << "After swap in function - d1: " << d1 << ", d2: " << d2 << std::endl;
    
    return 0;
}