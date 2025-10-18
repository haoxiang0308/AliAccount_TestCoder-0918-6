// Rust Ownership Concept Demonstration

fn main() {
    // Example 1: Basic ownership transfer
    println!("=== Example 1: Basic Ownership Transfer ===");
    let s1 = String::from("hello");
    let s2 = s1; // s1's ownership is moved to s2
    // println!("{}", s1); // This would cause a compile error: value borrowed here after move
    println!("s2: {}", s2);

    // Example 2: Ownership with functions
    println!("\n=== Example 2: Ownership with Functions ===");
    let s3 = String::from("world");
    take_ownership(s3); // s3's ownership is moved to the function
    // println!("{}", s3); // This would cause a compile error
    
    let x = 5; // Integer types implement Copy trait
    make_copy(x); // x is copied, not moved
    println!("x is still accessible after make_copy: {}", x); // This works fine

    // Example 3: Functions that return values and transfer ownership
    println!("\n=== Example 3: Functions Returning Ownership ===");
    let s4 = String::from("hello");
    let s5 = takes_and_gives_back(s4); // Ownership moved to function and back
    println!("s5: {}", s5);

    // Example 4: Borrowing (using references)
    println!("\n=== Example 4: Borrowing (References) ===");
    let s6 = String::from("hello");
    let len = calculate_length(&s6); // Pass reference, not ownership
    println!("The length of '{}' is {}.", s6, len); // s6 is still valid here

    // Example 5: Mutable borrowing
    println!("\n=== Example 5: Mutable Borrowing ===");
    let mut s7 = String::from("hello");
    println!("Before change: {}", s7);
    change(&mut s7); // Pass mutable reference
    println!("After change: {}", s7);

    // Example 6: Multiple immutable references or one mutable reference
    println!("\n=== Example 6: Borrowing Rules ===");
    let mut s8 = String::from("hello");
    
    // Multiple immutable references are allowed
    let r1 = &s8;
    let r2 = &s8;
    println!("r1: {}, r2: {}", r1, r2);
    
    // Now a mutable reference (this would cause an error if r1 and r2 were still in scope)
    {
        let r1 = &s8;
        let r2 = &s8;
        println!("r1: {}, r2: {}", r1, r2);
    } // r1 and r2 go out of scope here
    
    let r3 = &mut s8; // Now we can have a mutable reference
    println!("r3: {}", r3);
}

// Function that takes ownership of a String
fn take_ownership(some_string: String) {
    println!("Received ownership of: {}", some_string);
} // some_string goes out of scope and `drop` is called

// Function that works with copy types (integers implement Copy trait)
fn make_copy(some_integer: i32) {
    println!("Received a copy of integer: {}", some_integer);
} // some_integer goes out of scope, but nothing special happens

// Function that takes ownership and returns it
fn takes_and_gives_back(a_string: String) -> String {
    a_string // a_string is returned and moves ownership back to caller
}

// Function that borrows a reference to a String (no ownership transfer)
fn calculate_length(s: &String) -> usize {
    s.len() // We can read s but can't modify it
} // s goes out of scope, but since we don't own it, nothing happens

// Function that takes a mutable reference
fn change(some_string: &mut String) {
    some_string.push_str(", world"); // We can modify the string through the mutable reference
}