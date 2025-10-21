use std::fs::File;
use std::io::Write;
use serde::{Deserialize, Serialize};
use rand::{distributions::Alphanumeric, Rng};

#[derive(Debug, Serialize, Deserialize)]
struct User {
    name: String,
    age: u32,
}

fn main() {
    // Создаем экземпляр структуры User
    let user = User {
        name: String::from("Alice"),
        age: 30,
    };

    // Генерируем случайное имя файла
    let random_filename: String = rand::thread_rng()
        .sample_iter(&Alphanumeric)
        .take(10)
        .map(char::from)
        .collect();
    
    let full_filename = format!("/workspace/{}.txt", random_filename);

    // Сохраняем данные в файл
    let serialized_user = serde_json::to_string(&user).unwrap();
    let mut file = File::create(full_filename).unwrap();
    file.write_all(serialized_user.as_bytes()).unwrap();
    
    println!("User data saved to file: {}", file);
}

// Для использования serde и serde_json необходимо добавить зависимости в Cargo.toml
// serde = { version = "1.0", features = ["derive"] }
// serde_json = "1.0"
// rand = "0.8"