const std = @import("std");
const Point = struct {
    x: f32,
    y: f32,
};

pub fn main() !void {
    const point = Point{ .x = 3.5, .y = 7.2 };
    
    // Generate a random filename
    var prng = std.rand.DefaultPrng.init(@as(u64, @intFromPtr(&point)));
    var random_filename: [16]u8 = undefined;
    const alphabet = "abcdefghijklmnopqrstuvwxyz0123456789";
    
    for (&random_filename) |*byte| {
        byte.* = alphabet[prng.random().intRangeAtMost(usize, 0, alphabet.len - 1)];
    }
    
    const filename = try std.fmt.allocPrint(std.heap.page_allocator, "point_{}.dat", .{std.fmt.fmtSliceHexLower(&random_filename)});
    
    const file = try std.fs.cwd().createFile(filename, .{});
    defer file.close();
    
    // Serialize the point to the file
    try file.writeAll(std.mem.asBytes(&point));
    
    std.debug.print("Point ({d}, {d}) saved to file: {s}\n", .{ point.x, point.y, filename });
}