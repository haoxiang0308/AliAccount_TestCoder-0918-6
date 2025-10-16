// Rust Ownership Demo
// This program demonstrates the core concept of ownership in Rust

fn main() {
    println!("=== Rust Ownership Demo ===\n");

    // 1. Basic ownership transfer
    println!("1. Basic ownership transfer:");
    let s1 = String::from("hello");
    println!("s1 = {}", s1);
    
    let s2 = s1; // s1's ownership is moved to s2
    // println!("s1 = {}", s1); // This would cause a compile-time error!
    println!("s2 = {}", s2);
    println!("After moving s1 to s2, s1 is no longer valid\n");

    // 2. Ownership and functions
    println!("2. Ownership with functions:");
    let s3 = String::from("world");
    println!("Before function call, s3 = {}", s3);
    
    take_ownership(s3); // s3's ownership is moved to the function
    // println!("s3 = {}", s3); // This would cause a compile-time error!
    
    let x = 5; // Integer types implement Copy trait
    println!("Before function call, x = {}", x);
    make_copy(x); // x is copied, not moved
    println!("After function call, x = {}", x); // This works fine because x was copied
    println!();

    // 3. Returning values and ownership
    println!("3. Returning values and ownership:");
    let s4 = String::from("hello");
    println!("Initial value s4 = {}", s4);
    
    let (s5, len) = calculate_length(s4); // s4 is moved to the function and returned as s5
    println!("Returned string: {}, length: {}\n", s5, len);

    // 4. References and borrowing
    println!("4. References and borrowing:");
    let s6 = String::from("Rust");
    let len_ref = calculate_length_ref(&s6); // borrowing, no ownership transfer
    println!("String: {}, length: {} (s6 still owns the string)\n", s6, len_ref);

    // 5. Mutable references
    println!("5. Mutable references:");
    let mut s7 = String::from("Hello");
    println!("Before mutation: {}", s7);
    change_string(&mut s7); // mutable borrow
    println!("After mutation: {}", s7);
    println!();

    // 6. Demonstrating borrowing rules
    println!("6. Borrowing rules:");
    let mut s8 = String::from("test");
    let r1 = &s8; // immutable reference
    let r2 = &s8; // another immutable reference
    println!("r1 and r2 are valid: {}, {}", r1, r2);
    
    // let r3 = &mut s8; // This would cause a compile-time error!
    // println!("{}, {}, {}", r1, r2, r3);
    
    let r3 = &mut s8; // This is fine - we're done with r1 and r2
    println!("Now r3 is valid: {}", r3);
}

// Function that takes ownership of a String
fn take_ownership(some_string: String) {
    println!("Took ownership of: {}", some_string);
    // some_string goes out of scope here and is dropped
}

// Function that copies an integer (Copy trait)
fn make_copy(some_integer: i32) {
    println!("Made a copy of integer: {}", some_integer);
    // some_integer goes out of scope, but since i32 implements Copy, nothing special happens
}

// Function that takes ownership and returns ownership
fn calculate_length(s: String) -> (String, usize) {
    let length = s.len();
    (s, length) // Return both the string and its length
}

// Function that borrows a reference (no ownership transfer)
fn calculate_length_ref(s: &String) -> usize {
    s.len() // s is a reference, so it doesn't take ownership
}

// Function that mutates through a mutable reference
fn change_string(some_string: &mut String) {
    some_string.push_str(", world!");
}