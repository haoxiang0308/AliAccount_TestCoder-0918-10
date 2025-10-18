const std = @import("std");
const print = std.debug.print;
const ArrayList = std.ArrayList;

// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
    z: f32 = 0.0, // по умолчанию z = 0.0

    // Метод для отображения информации о точке
    pub fn display(self: Point) void {
        print("Point({d}, {d}, {d})\n", .{ self.x, self.y, self.z });
    }
};

pub fn main() !void {
    // Создаем экземпляр точки
    var point = Point{ .x = 10.5, .y = 20.3, .z = 5.2 };
    
    // Отображаем точку
    point.display();
    
    // Создаем рандомное имя файла
    var prng = std.rand.DefaultPrng.init(@as(u64, @intFromPtr(&point)));
    var rand = prng.random();
    
    var filename: [32]u8 = undefined;
    _ = std.fmt.bufPrint(&filename, "point_data_{}.bin", .{rand.int(u32)}) catch {
        std.debug.print("Failed to format filename\n", .{});
        return;
    };
    
    // Открываем файл для записи
    const file = try std.fs.cwd().createFile(filename[0..], .{});
    defer file.close();
    
    // Записываем структуру в файл
    try file.writeAll(std.mem.asBytes(&point));
    
    print("Point data saved to file: {s}\n", .{filename[0..]});
}