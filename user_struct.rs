// Определение структуры пользователя
#[derive(Debug)]
struct User {
    name: String,
    age: u32,
}

fn main() {
    // Создаем экземпляр структуры
    let user = User {
        name: String::from("Алексей"),
        age: 30,
    };

    // Выводим информацию о пользователе
    println!("Создан пользователь: {:?}", user);

    // Генерируем случайное имя файла
    use std::fs::File;
    use std::io::Write;
    use std::time::{SystemTime, UNIX_EPOCH};
    
    let now = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .expect("Время должна быть после эпохи UNIX")
        .as_nanos();
    
    let filename = format!("user_data_{}.txt", now);
    
    // Сохраняем информацию о пользователе в файл
    let mut file = File::create(&filename)
        .expect("Не удалось создать файл");
    
    writeln!(file, "Имя: {}", user.name)
        .expect("Не удалось записать имя в файл");
    writeln!(file, "Возраст: {}", user.age)
        .expect("Не удалось записать возраст в файл");
    
    println!("Данные пользователя сохранены в файл: {}", filename);
}