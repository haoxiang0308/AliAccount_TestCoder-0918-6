// Это Rust-код, который должен быть скомпилирован и запущен с помощью Rust-инструментов
// Для компиляции и запуска используйте: cargo run (в директории с Cargo.toml)

use std::fs::File;
use std::io::Write;
use serde::{Deserialize, Serialize};
use rand::{distributions::Alphanumeric, Rng};

#[derive(Serialize, Deserialize, Debug)]
struct User {
    name: String,
    age: u32,
}

fn main() -> Result<(), Box<dyn std::error::Error>> {
    // Создаем экземпляр структуры User
    let user = User {
        name: String::from("John Doe"),
        age: 30,
    };

    // Генерируем случайное имя файла
    let random_filename: String = rand::thread_rng()
        .sample_iter(&Alphanumeric)
        .take(10)
        .map(char::from)
        .collect::<String>()
        .to_owned() + ".json";

    // Сериализуем структуру в JSON и записываем в файл
    let json_data = serde_json::to_string_pretty(&user)?;
    let mut file = File::create(&random_filename)?;
    file.write_all(json_data.as_bytes())?;
    
    println!("Структура пользователя сохранена в файл: {}", random_filename);
    Ok(())
}