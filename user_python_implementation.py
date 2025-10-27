import json
import random
import string
from dataclasses import dataclass
from typing import Dict, Any

@dataclass
class User:
    """Rust-like User struct with name and age fields"""
    name: str
    age: int

    def to_dict(self) -> Dict[str, Any]:
        """Convert the User object to a dictionary"""
        return {
            "name": self.name,
            "age": self.age
        }

def generate_random_filename(extension: str = "json") -> str:
    """Generate a random filename with the given extension"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"user_data_{random_string}.{extension}"

def save_user_to_file(user: User, filename: str) -> None:
    """Save the user data to a file"""
    with open(filename, 'w') as file:
        json.dump(user.to_dict(), file, indent=2)

def main():
    # Create a new user (similar to Rust implementation)
    user = User(name="Alice", age=30)
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Save the user to the file
    save_user_to_file(user, random_filename)
    
    print(f"User data saved to file: {random_filename}")
    print(f"User: {user}")

if __name__ == "__main__":
    main()