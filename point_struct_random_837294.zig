// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
};

// Пример использования структуры
const origin = Point{ .x = 0.0, .y = 0.0 };
const point = Point{ .x = 5.5, .y = 3.7 };