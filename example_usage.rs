// Пример использования структуры User
// Этот код показывает, как будет выглядеть использование структуры в Rust

use std::fs::File;
use std::io::Write;
use std::time::{SystemTime, UNIX_EPOCH};

/// Структура пользователя с полями имя и возраст
#[derive(Debug)]
struct User {
    name: String,
    age: u32,
}

impl User {
    /// Создает нового пользователя с заданными параметрами
    fn new(name: String, age: u32) -> Self {
        User { name, age }
    }
}

fn main() {
    // Создаем экземпляр структуры
    let user = User::new("Алексей".to_string(), 30);

    // Выводим информацию о пользователе
    println!("Создан пользователь: {:?}", user);

    // Генерируем случайное имя файла на основе текущего времени
    let now = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .expect("Время должно быть после эпохи UNIX")
        .as_nanos();
    
    let filename = format!("user_data_rust_{}.txt", now);

    // Сохраняем информацию о пользователе в файл
    let mut file = File::create(&filename)
        .expect("Не удалось создать файл");
    
    writeln!(file, "Имя: {}", user.name)
        .expect("Не удалось записать имя в файл");
    writeln!(file, "Возраст: {}", user.age)
        .expect("Не удалось записать возраст в файл");
    
    println!("Данные пользователя сохранены в файл: {}", filename);
}