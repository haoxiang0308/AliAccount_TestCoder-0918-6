// Rust Ownership Demo
// This program demonstrates the core concepts of Rust ownership

fn main() {
    // 1. Ownership basics
    println!("=== Ownership Basics ===");
    let s1 = String::from("hello");
    println!("s1 = {}", s1);
    
    // Moving ownership - s1 is no longer valid after this
    let s2 = s1; // s1's ownership is moved to s2
    // println!("s1 = {}", s1); // This would cause a compile error!
    println!("s2 = {}", s2);
    
    // 2. Functions and ownership
    println!("\n=== Functions and Ownership ===");
    let s3 = String::from("world");
    takes_ownership(s3); // s3's ownership is moved to the function
    // println!("{}", s3); // This would cause a compile error!
    
    let x = 5;
    makes_copy(x); // x is copied (not moved) because it's an integer
    println!("x is still accessible after function call: {}", x);
    
    // 3. Return values and ownership
    println!("\n=== Return Values and Ownership ===");
    let s4 = gives_ownership(); // Function gives ownership to s4
    println!("s4 = {}", s4);
    
    let s5 = String::from("take and return");
    let s6 = takes_and_gives_back(s5); // s5 is moved to function, s6 gets ownership
    // println!("{}", s5); // This would cause a compile error!
    println!("s6 = {}", s6);
    
    // 4. References and borrowing
    println!("\n=== References and Borrowing ===");
    let s7 = String::from("reference demo");
    let len = calculate_length(&s7); // &s7 creates a reference to s7
    println!("The length of '{}' is {}.", s7, len);
    
    // Mutable references
    println!("\n=== Mutable References ===");
    let mut s8 = String::from("hello");
    println!("Before modification: {}", s8);
    change(&mut s8); // Pass a mutable reference
    println!("After modification: {}", s8);
    
    // 5. Multiple mutable references (with scope limitations)
    println!("\n=== Multiple Mutable References ===");
    let mut s9 = String::from("multiple");
    
    {
        let r1 = &mut s9;
        println!("First mutable borrow: {}", r1);
    } // r1 goes out of scope here, so we can create a new reference
    
    let r2 = &mut s9;
    println!("Second mutable borrow: {}", r2);
}

// Function that takes ownership of a String
fn takes_ownership(some_string: String) {
    println!("Received ownership of: {}", some_string);
} // some_string goes out of scope and `drop` is called

// Function that works with a copy (not ownership)
fn makes_copy(some_integer: i32) {
    println!("Received a copy of integer: {}", some_integer);
} // some_integer goes out of scope, but nothing special happens

// Function that gives ownership back
fn gives_ownership() -> String {
    let some_string = String::from("yours");
    some_string // Return ownership to the calling function
}

// Function that takes and returns ownership
fn takes_and_gives_back(a_string: String) -> String {
    a_string // Return ownership to the calling function
}

// Function that takes a reference (borrows) instead of taking ownership
fn calculate_length(s: &String) -> usize {
    s.len() // s is a reference, so it doesn't take ownership
} // s goes out of scope, but since it doesn't have ownership, nothing happens

// Function that modifies a mutable reference
fn change(some_string: &mut String) {
    some_string.push_str(", world!"); // Can modify because it's a mutable reference
}