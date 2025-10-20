#include <iostream>
#include <fstream>
#include <string>
#include <random>
#include <ctime>

// 模板函数：交换两个变量的值
template<typename T>
void swap_values(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

// 生成随机文件名
std::string generate_random_filename(const std::string& extension = ".txt") {
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(100000, 999999); // 生成6位随机数
    
    std::time_t now = std::time(0);
    std::string filename = "swap_result_" + std::to_string(now) + "_" + std::to_string(dis(gen)) + extension;
    
    return filename;
}

// 将交换后的值保存到随机命名的文件中
template<typename T>
std::string save_swap_result(T& a, T& b) {
    // 交换值
    swap_values(a, b);
    
    // 生成随机文件名
    std::string filename = generate_random_filename(".txt");
    
    // 保存到文件
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "After swap:\n";
        file << "Value 1: " << a << "\n";
        file << "Value 2: " << b << "\n";
        file.close();
        std::cout << "Swap result saved to: " << filename << std::endl;
    } else {
        std::cerr << "Error: Could not open file " << filename << " for writing." << std::endl;
        return "";
    }
    
    return filename;
}

// 示例用法
int main() {
    // 测试整数
    int int_a = 10, int_b = 20;
    std::cout << "Before swap - int_a: " << int_a << ", int_b: " << int_b << std::endl;
    std::string int_filename = save_swap_result(int_a, int_b);
    std::cout << "After swap - int_a: " << int_a << ", int_b: " << int_b << std::endl << std::endl;
    
    // 测试浮点数
    double double_a = 3.14, double_b = 2.71;
    std::cout << "Before swap - double_a: " << double_a << ", double_b: " << double_b << std::endl;
    std::string double_filename = save_swap_result(double_a, double_b);
    std::cout << "After swap - double_a: " << double_a << ", double_b: " << double_b << std::endl << std::endl;
    
    // 测试字符串
    std::string str_a = "Hello", str_b = "World";
    std::cout << "Before swap - str_a: " << str_a << ", str_b: " << str_b << std::endl;
    std::string str_filename = save_swap_result(str_a, str_b);
    std::cout << "After swap - str_a: " << str_a << ", str_b: " << str_b << std::endl;
    
    return 0;
}