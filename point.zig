const std = @import("std");
const Point = struct {
    x: f32,
    y: f32,
};

pub fn main() !void {
    const point = Point{ .x = 3.14, .y = 2.71 };
    
    // Генерируем случайное имя файла
    var seed: u64 = @bitCast(std.time.milliTimestamp());
    var random = std.rand.DefaultPrng.init(seed);
    const rand = random.random();
    
    var file_name_buffer: [20]u8 = undefined;
    const file_name = try std.fmt.bufPrint(&file_name_buffer, "point_{d}.dat", .{rand.int(u32)});
    
    var file = try std.fs.cwd().createFile(file_name, .{});
    defer file.close();
    
    // Записываем данные точки в файл
    try file.writeAll(std.mem.asBytes(&point));
    
    std.debug.print("Точка сохранена в файл: {s}\n", .{file_name});
}