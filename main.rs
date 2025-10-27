use serde::{Deserialize, Serialize};
use std::fs::File;
use std::io::Write;
use std::time::{SystemTime, UNIX_EPOCH};

/// Структура пользователя с полями имя и возраст
#[derive(Debug, Serialize, Deserialize)]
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
    
    let filename = format!("user_data_rust_{}.json", now);

    // Сохраняем информацию о пользователе в JSON-файл
    let user_json = serde_json::to_string_pretty(&user)
        .expect("Не удалось сериализовать пользователя в JSON");
    
    let mut file = File::create(&filename)
        .expect("Не удалось создать файл");
    
    file.write_all(user_json.as_bytes())
        .expect("Не удалось записать данные в файл");
    
    println!("Данные пользователя сохранены в файл: {}", filename);
}