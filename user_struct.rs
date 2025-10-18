// Определение структуры пользователя
#[derive(Debug, Clone)]
pub struct User {
    pub name: String,
    pub age: u32,
}

// Пример использования структуры
fn main() {
    let user = User {
        name: String::from("Алексей"),
        age: 30,
    };
    
    println!("Создан пользователь: {:?}", user);
    
    // Сохранение в файл со случайным именем
    save_user_to_random_file(&user);
}

// Функция для сохранения пользователя в файл со случайным именем
fn save_user_to_random_file(user: &User) {
    use std::fs::File;
    use std::io::Write;
    use std::time::{SystemTime, UNIX_EPOCH};
    
    // Генерация случайного имени файла на основе текущего времени
    let now = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .expect("Время должна быть после эпохи UNIX");
    let filename = format!("user_data_{}.txt", now.as_nanos());
    
    let mut file = File::create(&filename)
        .expect("Не удалось создать файл");
    
    writeln!(file, "Имя: {}", user.name)
        .expect("Не удалось записать имя");
    writeln!(file, "Возраст: {}", user.age)
        .expect("Не удалось записать возраст");
    
    println!("Данные пользователя сохранены в файл: {}", filename);
}