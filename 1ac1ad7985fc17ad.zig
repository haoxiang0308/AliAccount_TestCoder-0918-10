const std = @import("std");

// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
};

pub fn main() void {
    // Создание экземпляра структуры Point
    const point = Point{ .x = 10.5, .y = 20.3 };

    // Вывод информации о точке
    std.debug.print("Point: x = {}, y = {}\n", .{ point.x, point.y });
}