const std = @import("std");
const Point = struct {
    x: f32,
    y: f32,
};

pub fn main() !void {
    const point = Point{ .x = 10.5, .y = 20.3 };
    
    // Generate a random filename
    var prng = std.rand.DefaultPrng.init(@as(u64, @intFromPtr(&point)));
    var rand = prng.random();
    var filename_buffer: [20]u8 = undefined;
    const filename = try std.fmt.bufPrint(&filename_buffer, "point_{}.dat", .{rand.int(u32)});
    
    // Write the point to the file
    const file = try std.fs.cwd().createFile(filename, .{});
    defer file.close();
    
    try file.writeAll(std.mem.asBytes(&point));
    
    std.debug.print("Point {{x={}, y={}}} saved to file: {s}\n", .{ point.x, point.y, filename });
}