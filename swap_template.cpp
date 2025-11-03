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
std::string generateRandomFileName(const std::string& extension = ".txt") {
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(10000, 99999);
    
    // 使用时间作为种子的一部分，确保文件名唯一
    auto time_now = std::time(nullptr);
    std::string filename = "swap_data_" + std::to_string(time_now) + "_" + std::to_string(dis(gen)) + extension;
    
    return filename;
}

// 将交换后的值保存到随机命名的文件中
template<typename T>
void saveSwapToFile(T& a, T& b, const std::string& filename) {
    // 先交换值
    swapValues(a, b);
    
    // 保存到文件
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "After swap:\n";
        file << "Value 1: " << a << "\n";
        file << "Value 2: " << b << "\n";
        file.close();
        std::cout << "Values saved to file: " << filename << std::endl;
    } else {
        std::cerr << "Could not open file: " << filename << std::endl;
    }
}

int main() {
    // 测试整数交换
    int int1 = 10, int2 = 20;
    std::cout << "Before swap (integers): " << int1 << ", " << int2 << std::endl;
    
    std::string intFileName = generateRandomFileName(".txt");
    saveSwapToFile(int1, int2, intFileName);
    std::cout << "After swap (integers): " << int1 << ", " << int2 << std::endl;
    
    // 测试浮点数交换
    double double1 = 3.14, double2 = 2.71;
    std::cout << "\nBefore swap (doubles): " << double1 << ", " << double2 << std::endl;
    
    std::string doubleFileName = generateRandomFileName(".txt");
    saveSwapToFile(double1, double2, doubleFileName);
    std::cout << "After swap (doubles): " << double1 << ", " << double2 << std::endl;
    
    // 测试字符串交换
    std::string str1 = "Hello", str2 = "World";
    std::cout << "\nBefore swap (strings): " << str1 << ", " << str2 << std::endl;
    
    std::string stringFileName = generateRandomFileName(".txt");
    saveSwapToFile(str1, str2, stringFileName);
    std::cout << "After swap (strings): " << str1 << ", " << str2 << std::endl;
    
    return 0;
}