// Rust structure for a user with name and age
struct User {
    name: String,
    age: u32,
}

// Example of creating and using a User instance
fn main() {
    let user = User {
        name: String::from("Alice"),
        age: 30,
    };
    
    println!("User created: {{ name: \"{}\", age: {} }}", user.name, user.age);
}
