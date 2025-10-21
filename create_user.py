import random
import string
import os
from datetime import datetime

# Define the Rust structure as a string
rust_code = '''// Rust structure for a user
struct User {
    name: String,
    age: u32,
}

impl User {
    fn new(name: String, age: u32) -> User {
        User { name, age }
    }
    
    fn display(&self) -> String {
        format!("User {{ name: \\\"{}\\\", age: {} }}", self.name, self.age)
    }
}
'''

# Create the Rust structure content
user_data = '''// Rust structure for a user with name and age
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
    
    println!("User created: {{ name: \\\"{}\\\", age: {} }}", user.name, user.age);
}
'''

# Generate a random filename
random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
filename = f"{random_name}.rs"

# Write the Rust code to the file
with open(filename, 'w') as f:
    f.write(user_data)

print(f"Rust User structure saved to file: {filename}")
print("Content of the file:")
print(user_data)