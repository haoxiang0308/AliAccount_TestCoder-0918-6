// Rust Ownership Demonstration
//
// This code demonstrates the three core rules of Rust ownership:
// 1. Each value in Rust has a variable that's called its owner.
// 2. There can only be one owner at a time.
// 3. When the owner goes out of scope, the value will be dropped.

fn main() {
    // Example 1: Basic ownership transfer
    println!("=== Example 1: Basic ownership transfer ===");
    let s1 = String::from("hello");
    let s2 = s1;  // s1 is moved to s2, s1 is no longer valid
    
    // The following line would cause a compile error because s1 was moved:
    // println!("{}", s1);  // Error: value borrowed here after move
    
    println!("s2: {}", s2);

    // Example 2: Ownership with functions
    println!("\n=== Example 2: Ownership with functions ===");
    let s3 = String::from("world");
    take_ownership(s3);  // s3 is moved into the function
    // println!("{}", s3);  // Error: value borrowed here after move
    
    let x = 5;
    make_copy(x);  // x is copied (not moved) because i32 implements Copy trait
    println!("x is still valid after function call: {}", x);

    // Example 3: Functions that return values
    println!("\n=== Example 3: Functions that return values ===");
    let s4 = gives_ownership();  // Function returns ownership
    let s5 = String::from("hello");
    let s6 = takes_and_gives_back(s5);  // Takes ownership and returns it
    println!("s4: {}, s6: {}", s4, s6);
    
    // Example 4: References and borrowing
    println!("\n=== Example 4: References and borrowing ===");
    let s7 = String::from("hello");
    let len = calculate_length(&s7);  // Pass a reference, no ownership transferred
    println!("The length of '{}' is {}.", s7, len);  // s7 is still valid here
    
    // Example 5: Mutable references
    println!("\n=== Example 5: Mutable references ===");
    let mut s8 = String::from("hello");
    println!("Before modification: {}", s8);
    change(&mut s8);  // Pass a mutable reference
    println!("After modification: {}", s8);
    
    // Example 6: Preventing multiple mutable references
    println!("\n=== Example 6: Borrow checker in action ===");
    let mut s9 = String::from("hello");
    
    {
        let r1 = &mut s9;  // Mutable borrow starts here
        println!("Inside scope with mutable borrow: {}", r1);
    }  // Mutable borrow ends here
    
    let r2 = &s9;  // Now we can borrow immutably
    println!("After previous mutable borrow ended: {}", r2);
}

// Function that takes ownership of a String
fn take_ownership(some_string: String) {
    println!("The string '{}' is now owned by this function and will be dropped when the function ends.", some_string);
} 

// Function that works with a copy (for types that implement Copy trait)
fn make_copy(some_integer: i32) {
    println!("The integer {} is copied, not moved.", some_integer);
}

// Function that gives ownership to the caller
fn gives_ownership() -> String {
    let some_string = String::from("hello from function");
    some_string  // Return ownership to the caller
}

// Function that takes ownership and returns it
fn takes_and_gives_back(a_string: String) -> String {
    a_string  // Return ownership to the caller
}

// Function that borrows a reference (no ownership transferred)
fn calculate_length(s: &String) -> usize {
    s.len()  // Return the length but don't take ownership
}  // s is a reference, so nothing is dropped here

// Function that modifies a mutable reference
fn change(some_string: &mut String) {
    some_string.push_str(", world!");
}