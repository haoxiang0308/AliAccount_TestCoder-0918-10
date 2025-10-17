const std = @import("std");
const print = std.debug.print;
const ArrayList = std.ArrayList;

// Определяем структуру точки
const Point = struct {
    x: f32,
    y: f32,
    
    // Метод для вывода информации о точке
    pub fn display(self: Point) void {
        print("Point({d:.2}, {d:.2})\n", .{ self.x, self.y });
    }
};

pub fn main() !void {
    // Создаем экземпляр точки
    const point = Point{ .x = 3.14, .y = 2.71 };
    
    // Выводим информацию о точке
    point.display();
    
    // Генерируем случайное имя файла
    var prng = std.rand.DefaultPrng.init(@as(u64, @intFromPtr(&point)));
    var rand = prng.random();
    
    var file_name: [16]u8 = undefined;
    const charset = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
    
    for (&file_name) |*char| {
        char.* = charset[rand.uintAtMost(usize, charset.len - 1)];
    }
    
    // Добавляем расширение .txt
    var full_file_name = ArrayList(u8).init(std.heap.page_allocator);
    defer full_file_name.deinit();
    
    try full_file_name.appendSlice(&file_name);
    try full_file_name.appendSlice(".txt");
    
    print("Сохраняем точку в файл: {s}\n", .{full_file_name.items});
    
    // Открываем файл для записи
    const file = try std.fs.cwd().createFile(full_file_name.items, .{});
    defer file.close();
    
    // Записываем информацию о точке в файл
    try file.writer().print("Point coordinates:\n", .{});
    try file.writer().print("X: {d:.2}\n", .{point.x});
    try file.writer().print("Y: {d:.2}\n", .{point.y});
    
    print("Точка успешно сохранена в файл {s}\n", .{full_file_name.items});
}