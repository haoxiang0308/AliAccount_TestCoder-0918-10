#include <iostream>
#include <fstream>
#include <string>
#include <random>
#include <sstream>

// 模板函数：交换两个变量的值
template<typename T>
void swap(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

// 模板函数：生成随机文件名
std::string generateRandomFilename(const std::string& extension = ".txt") {
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(0, 999999);
    
    std::ostringstream oss;
    oss << "swap_data_" << dis(gen) << extension;
    return oss.str();
}

// 模板函数：交换两个变量的值并将结果保存到随机命名的文件中
template<typename T>
void swapAndSave(T& a, T& b, const std::string& variableName = "variable") {
    // 生成随机文件名
    std::string filename = generateRandomFilename(".txt");
    
    // 打开文件进行写入
    std::ofstream file(filename);
    
    if (!file.is_open()) {
        std::cerr << "无法创建文件: " << filename << std::endl;
        return;
    }
    
    // 记录交换前的值
    file << "交换前的值:\n";
    file << variableName << "1: " << a << "\n";
    file << variableName << "2: " << b << "\n\n";
    
    // 执行交换
    swap(a, b);
    
    // 记录交换后的值
    file << "交换后的值:\n";
    file << variableName << "1: " << a << "\n";
    file << variableName << "2: " << b << "\n";
    
    file.close();
    
    std::cout << "交换操作完成，数据已保存到文件: " << filename << std::endl;
}

// 非模板版本的swap函数，用于演示
void demonstrateSwap() {
    std::cout << "演示交换功能:\n";
    
    // 测试整数
    int x = 10, y = 20;
    std::cout << "整数交换前: x=" << x << ", y=" << y << std::endl;
    swapAndSave(x, y, "int_");
    std::cout << "整数交换后: x=" << x << ", y=" << y << std::endl << std::endl;
    
    // 测试浮点数
    double a = 3.14, b = 2.71;
    std::cout << "浮点数交换前: a=" << a << ", b=" << b << std::endl;
    swapAndSave(a, b, "double_");
    std::cout << "浮点数交换后: a=" << a << ", b=" << b << std::endl << std::endl;
    
    // 测试字符串
    std::string str1 = "Hello", str2 = "World";
    std::cout << "字符串交换前: str1=" << str1 << ", str2=" << str2 << std::endl;
    swapAndSave(str1, str2, "string_");
    std::cout << "字符串交换后: str1=" << str1 << ", str2=" << str2 << std::endl;
}

int main() {
    demonstrateSwap();
    return 0;
}