const std = @import("std");
const print = std.debug.print;
const ArrayList = std.ArrayList;

// Структура для хранения информации о точке
const Point = struct {
    x: f64,
    y: f64,
    z: f64 = 0.0,  // по умолчанию z = 0
    
    // Метод для вывода информации о точке
    pub fn display(self: Point) void {
        print("Point({d}, {d}, {d})\n", .{ self.x, self.y, self.z });
    }
    
    // Метод для вычисления расстояния до начала координат
    pub fn distanceFromOrigin(self: Point) f64 {
        return @sqrt(self.x * self.x + self.y * self.y + self.z * self.z);
    }
};

pub fn main() !void {
    // Создаем экземпляр точки
    var point = Point{ .x = 3.0, .y = 4.0, .z = 5.0 };
    
    // Выводим информацию о точке
    point.display();
    
    // Выводим расстояние до начала координат
    print("Distance from origin: {d}\n", .{point.distanceFromOrigin()});
    
    // Генерируем случайное имя файла
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();
    
    var random_name = ArrayList(u8).init(allocator);
    defer random_name.deinit();
    
    // Добавляем префикс
    try random_name.appendSlice("point_data_");
    
    // Генерируем случайные символы для имени файла
    const random = std.crypto.random;
    const letters = "abcdefghijklmnopqrstuvwxyz0123456789";
    
    for (0..8) |_| {
        const index = random.intRangeAtMost(usize, 0, letters.len - 1);
        try random_name.append(letters[index]);
    }
    
    try random_name.appendSlice(".dat");
    
    // Сохраняем точку в файл
    const file = try std.fs.cwd().createFile(random_name.items, .{});
    defer file.close();
    
    // Записываем данные точки в файл
    try file.writeAll(std.mem.asBytes(&point));
    
    print("Point data saved to file: {s}\n", .{random_name.items});
}