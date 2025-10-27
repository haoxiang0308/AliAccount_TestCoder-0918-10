// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
};

// Функция для сохранения точки в файл
pub fn savePointToFile(point: Point, filename: []const u8) !void {
    const file = try std.fs.cwd().createFile(filename, .{});
    defer file.close();
    
    // Записываем точку в файл
    try file.writer().print("Point(x: {}, y: {})", .{ point.x, point.y });
}

pub fn main() !void {
    // Создаем экземпляр точки
    const myPoint = Point{ .x = 3.5, .y = 7.2 };
    
    // Генерируем случайное имя файла
    var buf: [64]u8 = undefined;
    const random_name = try std.fmt.bufPrint(&buf, "point_{}.txt", .{std.time.timestamp()});
    
    // Сохраняем точку в файл
    try savePointToFile(myPoint, random_name);
    
    std.debug.print("Точка сохранена в файл: {s}\n", .{random_name});
}

const std = @import("std");