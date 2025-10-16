// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
    
    // Метод для создания новой точки
    pub fn init(x: f32, y: f32) Point {
        return Point{ .x = x, .y = y };
    }
    
    // Метод для получения расстояния от начала координат
    pub fn distanceFromOrigin(self: Point) f32 {
        return @sqrt(self.x * self.x + self.y * self.y);
    }
    
    // Метод для строкового представления точки
    pub fn toString(self: Point) [64]u8 {
        var buffer: [64]u8 = undefined;
        _ = std.fmt.bufPrint(&buffer, "Point({d}, {d})", .{ self.x, self.y }) catch {
            @panic("Buffer too small");
        };
        return buffer;
    }
};

const std = @import("std");
const io = std.io;
const ArrayList = std.ArrayList;
const heap = std.heap;

pub fn main() !void {
    // Создаем точку
    var point = Point.init(3.0, 4.0);
    
    // Выводим информацию о точке
    const stdout_file = io.getStdOut();
    const stdout = io.bufferedWriter(stdout_file.writer());
    try stdout.writer().print("Created point: {d}, {d}\n", .{ point.x, point.y });
    try stdout.writer().print("Distance from origin: {d}\n", .{point.distanceFromOrigin()});
    _ = try stdout.flush();
    
    // Сохраняем точку в файл со случайным именем
    const random_name = try generateRandomFileName();
    var file = try std.fs.cwd().createFile(random_name, .{});
    defer file.close();
    
    // Записываем информацию о точке в файл
    try file.writeAll(try std.fmt.allocPrint(std.heap.page_allocator, 
        "Point coordinates: x={d}, y={d}\nDistance from origin: {d}\n", 
        .{ point.x, point.y, point.distanceFromOrigin() }));
    
    try stdout.writer().print("Point data saved to file: {s}\n", .{random_name});
    _ = try stdout.flush();
}

// Функция для генерации случайного имени файла
fn generateRandomFileName() ![]const u8 {
    const allocator = std.heap.page_allocator;
    var buf: [13]u8 = undefined;
    
    // Генерируем случайные символы
    for (buf[0..12]) |*b| {
        const r = std.crypto.random.int(u8) % 62;
        if (r < 10) {
            b.* = '0' + r;
        } else if (r < 36) {
            b.* = 'A' + (r - 10);
        } else {
            b.* = 'a' + (r - 36);
        }
    }
    buf[12] = 0;
    
    return try std.fmt.allocPrint(allocator, "{s}.txt", .{buf[0..12]});
}