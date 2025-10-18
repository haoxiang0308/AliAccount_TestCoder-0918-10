#include <iostream>
#include <vector>
#include <algorithm>
#include <random>
#include <string>
#include <fstream>

int main() {
    // Пример массива
    std::vector<int> arr = {3, 5, 7, 2, 8, 6, 4};

    // Найти максимальный элемент
    int max_element = *std::max_element(arr.begin(), arr.end());

    std::cout << "Максимальный элемент в массиве: " << max_element << std::endl;

    // Генерация случайного имени файла
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(1000, 9999);
    std::string filename = "output_" + std::to_string(dis(gen)) + ".txt";

    // Запись результата в файл
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "Максимальный элемент в массиве: " << max_element << std::endl;
        file.close();
        std::cout << "Результат записан в файл: " << filename << std::endl;
    } else {
        std::cerr << "Не удалось открыть файл для записи!" << std::endl;
    }

    return 0;
}