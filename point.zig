const std = @import("std");
const print = std.debug.print;

// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
};

pub fn main() !void {
    // Создаем экземпляр точки
    const point = Point{ .x = 3.5, .y = 7.2 };
    
    // Выводим информацию о точке
    print("Point coordinates: x = {}, y = {}\n", .{ point.x, point.y });
    
    // Открываем файл для записи (в данном случае, просто создаем файл)
    const file_name = "random_point_data_12345.zig"; // Случайное имя файла
    const file = try std.fs.cwd().createFile(file_name, .{});
    defer file.close();
    
    // Записываем информацию о точке в файл
    try file.writer().print("Point{{ .x = {}, .y = {} }}", .{ point.x, point.y });
    
    print("Point data saved to file: {}\n", .{file_name});
}