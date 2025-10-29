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
    
    std::ostringstream oss;
    oss << "swap_result_" << dis(gen) << extension;
    return oss.str();
}

// 将交换后的值保存到随机命名的文件中
template<typename T>
bool saveSwapResult(T& a, T& b, const std::string& variableNameA = "a", const std::string& variableNameB = "b") {
    // 交换值
    swapValues(a, b);
    
    // 生成随机文件名
    std::string filename = generateRandomFilename(".txt");
    
    // 打开文件进行写入
    std::ofstream outFile(filename);
    if (!outFile.is_open()) {
        std::cerr << "无法创建文件: " << filename << std::endl;
        return false;
    }
    
    // 写入交换后的值
    outFile << "交换后的值:" << std::endl;
    outFile << variableNameA << " = " << a << std::endl;
    outFile << variableNameB << " = " << b << std::endl;
    
    outFile.close();
    
    std::cout << "交换结果已保存到文件: " << filename << std::endl;
    return true;
}

int main() {
    // 示例：交换整数
    int x = 10, y = 20;
    std::cout << "交换前: x = " << x << ", y = " << y << std::endl;
    saveSwapResult(x, y, "x", "y");
    std::cout << "交换后: x = " << x << ", y = " << y << std::endl << std::endl;
    
    // 示例：交换浮点数
    double a = 3.14, b = 2.71;
    std::cout << "交换前: a = " << a << ", b = " << b << std::endl;
    saveSwapResult(a, b, "a", "b");
    std::cout << "交换后: a = " << a << ", b = " << b << std::endl << std::endl;
    
    // 示例：交换字符串
    std::string str1 = "Hello", str2 = "World";
    std::cout << "交换前: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    saveSwapResult(str1, str2, "str1", "str2");
    std::cout << "交换后: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    
    return 0;
}