const std = @import("std");
const Point = struct {
    x: f64,
    y: f64,
};

pub fn main() !void {
    const point = Point{ .x = 3.14, .y = 2.71 };
    
    // Генерируем случайное имя файла
    var prng = std.rand.DefaultPrng.init(@as(u64, @intFromPtr(&point)));
    var rand = prng.random();
    
    var file_name: [16]u8 = undefined;
    const alphabet = "abcdefghijklmnopqrstuvwxyz0123456789";
    for (&file_name) |*char| {
        char.* = alphabet[rand.intRangeAtMost(usize, 0, alphabet.len - 1)];
    }
    
    const file_name_str = try std.fmt.bufPrintZ(&file_name, "{s}.dat", .{&file_name});
    
    // Открываем файл для записи
    const file = try std.fs.cwd().createFile(file_name_str, .{});
    defer file.close();
    
    // Записываем структуру в файл
    try file.writeStruct(point);
    
    std.debug.print("Структура точки сохранена в файл: {s}\n", .{file_name_str});
    std.debug.print("Координаты точки: x = {}, y = {}\n", .{ point.x, point.y });
}