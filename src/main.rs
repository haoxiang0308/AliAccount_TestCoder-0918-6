use std::fs::File;
use std::io::Write;
use std::time::{SystemTime, UNIX_EPOCH};

// Определение структуры пользователя
#[derive(Debug)]
struct User {
    name: String,
    age: u32,
}

fn main() {
    // Создание экземпляра структуры User
    let user = User {
        name: String::from("Алексей"),
        age: 30,
    };

    println!("Создан пользователь: {:?}", user);

    // Генерация случайного имени файла на основе текущего времени
    let now = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .expect("Время должно быть после эпохи UNIX");
    let filename = format!("user_data_{}.txt", now.as_nanos());

    // Сохранение данных в файл
    let mut file = File::create(&filename)
        .expect("Не удалось создать файл");
    
    writeln!(file, "Имя: {}", user.name)
        .expect("Не удалось записать имя");
    writeln!(file, "Возраст: {}", user.age)
        .expect("Не удалось записать возраст");

    println!("Данные пользователя сохранены в файл: {}", filename);
}