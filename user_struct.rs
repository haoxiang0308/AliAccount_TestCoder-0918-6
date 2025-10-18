use std::fs::File;
use std::io::Write;
use serde::{Serialize, Deserialize};
use rand::{distributions::Alphanumeric, Rng};

// Определение структуры пользователя
#[derive(Serialize, Deserialize, Debug)]
struct User {
    name: String,
    age: u32,
}

fn main() -> Result<(), Box<dyn std::error::Error>> {
    // Создание экземпляра структуры User
    let user = User {
        name: String::from("Алексей"),
        age: 30,
    };

    // Генерация случайного имени файла
    let random_filename: String = rand::thread_rng()
        .sample_iter(&Alphanumeric)
        .take(10)
        .map(char::from)
        .collect::<String>() + ".txt";

    // Сохранение структуры в файл
    let serialized = serde_json::to_string(&user)?;
    let mut file = File::create(&random_filename)?;
    file.write_all(serialized.as_bytes())?;
    
    println!("Структура пользователя сохранена в файл: {}", random_filename);
    Ok(())
}