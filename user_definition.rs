/// Структура, представляющая пользователя с полями имени и возраста
#[derive(Debug, Clone, PartialEq)]
pub struct User {
    pub name: String,
    pub age: u32,
}

impl User {
    /// Создает нового пользователя с заданным именем и возрастом
    pub fn new(name: String, age: u32) -> Self {
        User { name, age }
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn test_user_creation() {
        let user = User::new("Alice".to_string(), 30);
        assert_eq!(user.name, "Alice");
        assert_eq!(user.age, 30);
    }
}