const std = @import("std");
const print = std.debug.print;
const ArrayList = std.ArrayList;

// Структура для хранения информации о точке
const Point = struct {
    x: f64,
    y: f64,
    
    // Метод для преобразования точки в строку
    pub fn toString(self: Point, allocator: std.mem.Allocator) ![]u8 {
        return try std.fmt.allocPrint(allocator, "Point{{ .x = {}, .y = {} }}", .{ self.x, self.y });
    }
};

pub fn main() !void {
    // Создаем экземпляр точки
    const point = Point{ .x = 3.14, .y = 2.71 };
    
    // Получаем стандартный аллокатор
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();
    
    // Генерируем случайное имя файла
    var random_name: [16]u8 = undefined;
    for (&random_name) |*byte| {
        byte.* = std.fmt.comptimePrint("abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"[std.crypto.random.intRangeAtMost(u8, 0, 61)]);
    }
    
    // Альтернативный способ генерации случайного имени, так как вышеуказанный может не сработать без std.crypto
    const chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
    var seed: u64 = 0;
    const time = std.time.milliTimestamp();
    seed = @truncate(time);
    var prng = std.rand.DefaultPrng.init(seed);
    var rand = prng.random();
    
    var filename: [16]u8 = undefined;
    for (&filename) |*char| {
        char.* = chars[rand.intRangeAtMost(u8, 0, 61)];
    }
    
    // Добавляем расширение .txt
    const filename_with_ext = try std.fmt.allocPrint(allocator, "{s}.txt", .{filename[0..]});
    defer allocator.free(filename_with_ext);
    
    // Открываем файл для записи
    const file = try std.fs.cwd().createFile(filename_with_ext, .{});
    defer file.close();
    
    // Преобразуем точку в строку и записываем в файл
    const point_str = try point.toString(allocator);
    defer allocator.free(point_str);
    
    try file.writeAll(point_str);
    
    print("Точка сохранена в файл: {s}\n", .{filename_with_ext});
}