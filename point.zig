const std = @import("std");
const print = std.debug.print;
const fmt = std.fmt;
const fs = std.fs;
const ArrayList = std.ArrayList;

// Структура для хранения информации о точке
const Point = struct {
    x: f64,
    y: f64,
    
    // Метод для строкового представления точки
    pub fn toString(self: Point, allocator: std.mem.Allocator) ![]u8 {
        return try std.fmt.allocPrint(allocator, "Point({d}, {d})", .{ self.x, self.y });
    }
};

pub fn main() !void {
    // Создаем экземпляр точки
    const point = Point{ .x = 3.14, .y = 2.71 };
    
    // Получаем стандартный аллокатор
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();
    
    // Генерируем случайное имя файла
    var buf: [16]u8 = undefined;
    std.crypto.random.bytes(&buf);
    const filename = try std.fmt.allocPrint(allocator, "point_{s}.txt", .{std.fmt.fmtSliceHexLower(&buf[0..8])});
    
    // Открываем файл для записи
    const file = try fs.cwd().createFile(filename, .{});
    defer file.close();
    
    // Записываем информацию о точке в файл
    try file.writeAll(try point.toString(allocator));
    
    print("Point data saved to file: {s}\n", .{filename});
}