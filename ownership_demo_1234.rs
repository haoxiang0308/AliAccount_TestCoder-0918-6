// Rust Ownership Demonstration
// This program shows how Rust's ownership system works with examples

fn main() {
    // Example 1: Basic ownership transfer
    println!("=== Example 1: Basic Ownership Transfer ===");
    let s1 = String::from("hello");
    let s2 = s1; // s1 is moved to s2, s1 is no longer valid
    
    // The following line would cause a compile-time error:
    // println!("s1: {}", s1); // Error: value borrowed here after move
    
    println!("s2: {}", s2); // This works fine
    
    // Example 2: Ownership with functions
    println!("\n=== Example 2: Ownership with Functions ===");
    let s3 = String::from("world");
    takes_ownership(s3); // s3 is moved into the function
    
    // The following line would cause a compile-time error:
    // println!("s3: {}", s3); // Error: value borrowed here after move
    
    let x = 5;
    makes_copy(x); // x is copied (not moved) because it's an integer
    println!("x is still valid after function call: {}", x); // This works fine
    
    // Example 3: Functions that return values
    println!("\n=== Example 3: Functions that Return Values ===");
    let s4 = gives_ownership(); // Function gives ownership to s4
    println!("s4: {}", s4);
    
    let s5 = String::from("rust");
    let s6 = takes_and_gives_back(s5); // s5 is moved to function, s6 gets returned value
    println!("s6: {}", s6);
    
    // Example 4: Borrowing
    println!("\n=== Example 4: Borrowing ===");
    let s7 = String::from("hello");
    let len = calculate_length(&s7); // &s7 creates a reference to s7
    println!("The length of '{}' is {}.", s7, len); // s7 is still valid here
    
    // Example 5: Mutable borrowing
    println!("\n=== Example 5: Mutable Borrowing ===");
    let mut s8 = String::from("hello");
    println!("Before change: {}", s8);
    change(&mut s8); // Change with mutable reference
    println!("After change: {}", s8);
    
    // Example 6: Preventing multiple mutable references
    println!("\n=== Example 6: Multiple Mutable References (Commented out to compile) ===");
    // The following code would cause a compile-time error:
    /*
    let r1 = &mut s8;
    let r2 = &mut s8;
    println!("{}, {}", r1, r2); // Error: cannot borrow as mutable more than once
    */
    println!("Multiple mutable references are prevented at compile time");
}

// Function that takes ownership of a String
fn takes_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string goes out of scope here and is dropped
}

// Function that works with a copy (for types that implement Copy trait)
fn makes_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
    // some_integer goes out of scope, but since it's Copy, nothing special happens
}

// Function that gives ownership to the caller
fn gives_ownership() -> String {
    let some_string = String::from("hello from function");
    some_string // Return the string, transferring ownership
}

// Function that takes ownership and then returns it
fn takes_and_gives_back(a_string: String) -> String {
    a_string // Return the input string, transferring ownership back
}

// Function that borrows a reference to a string (no ownership transfer)
fn calculate_length(s: &String) -> usize {
    s.len() // We can use s here, but we don't own it
} // s goes out of scope, but since we don't own it, nothing happens

// Function that mutably borrows a string
fn change(some_string: &mut String) {
    some_string.push_str(", world!");
}