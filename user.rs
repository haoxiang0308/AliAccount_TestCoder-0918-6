use std::fs::File;
use std::io::Write;
use std::collections::HashMap;

// Simple struct for a user with name and age
struct User {
    name: String,
    age: u32,
}

impl User {
    fn new(name: String, age: u32) -> User {
        User { name, age }
    }
    
    fn to_string(&self) -> String {
        format!("User {{ name: \"{}\", age: {} }}", self.name, self.age)
    }
}

fn main() {
    // Create a new user
    let user = User::new(String::from("Alice"), 30);

    // Generate a random filename using current time for uniqueness
    use std::time::{SystemTime, UNIX_EPOCH};
    let time = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .expect("Time went backwards")
        .as_millis();
    let filename = format!("user_data_{}.txt", time);
    
    // Serialize the user to a string
    let user_data = user.to_string();
    
    // Write to the file
    let mut file = File::create(&filename).expect("Unable to create file");
    file.write_all(user_data.as_bytes()).expect("Unable to write to file");
    
    println!("User saved to file: {}", filename);
    println!("User data: {}", user_data);
}