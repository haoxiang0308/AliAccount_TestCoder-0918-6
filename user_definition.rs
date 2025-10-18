// Определение структуры пользователя в Rust
#[derive(Debug)]
struct User {
    name: String,
    age: u32,
}

// Пример создания экземпляра структуры
fn main() {
    let user = User {
        name: String::from("Иван"),
        age: 25,
    };
    
    println!("Создан пользователь: {:?}", user);
}