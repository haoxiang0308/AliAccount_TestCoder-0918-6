use std::fs::File;
use std::io::Write;
use serde::{Serialize, Deserialize};
use rand::Rng;

#[derive(Serialize, Deserialize, Debug)]
struct User {
    name: String,
    age: u32,
}

fn main() {
    // Create a new user
    let user = User {
        name: String::from("Alice"),
        age: 30,
    };

    // Generate a random filename
    let mut rng = rand::thread_rng();
    let random_filename = format!("user_data_{}.json", rng.gen::<u32>());
    
    // Serialize the user struct to JSON and write to the file
    let user_json = serde_json::to_string(&user).expect("Failed to serialize user");
    let mut file = File::create(&random_filename).expect("Failed to create file");
    file.write_all(user_json.as_bytes()).expect("Failed to write to file");
    
    println!("User data saved to file: {}", random_filename);
    println!("User: {:?}", user);
}

// Add dependencies in a comment for reference
/*
Add these to your Cargo.toml:
[dependencies]
serde = { version = "1.0", features = ["derive"] }
serde_json = "1.0"
rand = "0.8"
*/