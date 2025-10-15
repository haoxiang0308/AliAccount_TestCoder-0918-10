const std = @import("std");

pub fn main() !void {
    const stdout = std.io.getStdOut().writer();
    try stdout.print("Hello from random Zig program!\n", .{});
    
    // Simple calculation example
    const result = add(5, 7);
    try stdout.print("5 + 7 = {d}\n", .{result});
}

fn add(a: i32, b: i32) i32 {
    return a + b;
}