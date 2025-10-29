-- Функция для вычисления площади круга
function calculate_circle_area(radius)
    local pi = 3.141592653589793
    return pi * radius * radius
end

-- Пример использования функции
local radius = 5
local area = calculate_circle_area(radius)
print("Площадь круга с радиусом " .. radius .. " равна " .. area)