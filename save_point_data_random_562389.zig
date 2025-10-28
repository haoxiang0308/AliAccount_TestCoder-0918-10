const std = @import("std");

// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
    
    // Метод для сохранения точки в файл
    pub fn saveToFile(self: Point, allocator: std.mem.Allocator, filename: []const u8) !void {
        var file = try std.fs.cwd().createFile(filename, .{});
        defer file.close();
        
        const writer = file.writer();
        try writer.print("Point: {{ .x = {}, .y = {} }}", .{ self.x, self.y });
    }
};

pub fn main() !void {
    // Создаем точку
    const point = Point{ .x = 10.5, .y = 20.3 };
    
    // Сохраняем точку в файл со случайным именем
    try point.saveToFile(std.heap.page_allocator, "point_output_982147.txt");
    
    std.debug.print("Point data saved successfully!\\n", .{});
}