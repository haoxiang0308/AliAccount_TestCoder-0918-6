const std = @import("std");
const Point = struct {
    x: f32,
    y: f32,
};

pub fn main() !void {
    const point = Point{ .x = 3.5, .y = 7.2 };
    
    // Generate a random filename
    var prng = std.rand.DefaultPrng.init(@as(u64, @intFromPtr(&point)));
    var rand = prng.random();
    
    var filename: [16]u8 = undefined;
    const alphabet = "abcdefghijklmnopqrstuvwxyz0123456789";
    for (&filename) |*char| {
        char.* = alphabet[rand.intRangeAtMost(usize, 0, alphabet.len - 1)];
    }
    
    const file = try std.fs.cwd().createFile(std.fmt.bufPrintZ(&filename, .{}) catch "point_data.txt", .{});
    defer file.close();
    
    try file.writer().print("Point coordinates: x={}, y={}\n", .{ point.x, point.y });
    
    std.debug.print("Point data saved to file: {s}\n", .{filename});
}