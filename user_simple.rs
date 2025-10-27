use std::fs::File;
use std::io::Write;
use std::time::{SystemTime, UNIX_EPOCH};

// Define the User struct
struct User {
    name: String,
    age: u32,
}

impl User {
    fn new(name: String, age: u32) -> Self {
        User { name, age }
    }

    // Convert user to a simple string representation
    fn to_string(&self) -> String {
        format!("User {{ name: \"{}\", age: {} }}", self.name, self.age)
    }
}

fn main() {
    // Create a new user
    let user = User::new(String::from("Alice"), 30);

    // Generate a random filename using current time
    let start = SystemTime::now();
    let since_the_epoch = start.duration_since(UNIX_EPOCH)
        .expect("Time went backwards");
    let random_filename = format!("user_data_{}.txt", since_the_epoch.as_nanos());

    // Write the user data to the file
    let mut file = File::create(&random_filename).expect("Failed to create file");
    file.write_all(user.to_string().as_bytes()).expect("Failed to write to file");

    println!("User data saved to file: {}", random_filename);
    println!("User: {}", user.to_string());
}