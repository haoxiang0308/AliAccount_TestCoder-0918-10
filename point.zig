const std = @import("std");
const Point = struct {
    x: f32,
    y: f32,
};

pub fn main() !void {
    const allocator = std.heap.page_allocator;
    var point = Point{ .x = 3.5, .y = 7.2 };
    
    // Генерируем случайное имя файла
    var random_bytes: [8]u8 = undefined;
    std.crypto.random.bytes(&random_bytes);
    var file_name_buffer: [64]u8 = undefined;
    var file_name = try std.fmt.bufPrint(&file_name_buffer, "point_{}.dat", .{std.fmt.fmtSliceHexLower(&random_bytes)});
    
    // Открываем файл для записи
    const file = try std.fs.cwd().createFile(file_name, .{});
    defer file.close();
    
    // Записываем структуру в файл
    try file.writeStruct(point);
    
    std.debug.print("Структура точки сохранена в файл: {s}\n", .{file_name});
    std.debug.print("Точка: x={}, y={}\n", .{ point.x, point.y });
}