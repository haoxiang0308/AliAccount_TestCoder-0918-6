// Rust Ownership Demonstration
// This code demonstrates the core concept of ownership in Rust

fn main() {
    println!("=== Rust Ownership Demo ===\n");

    // 1. Basic ownership transfer
    println!("1. Basic Ownership Transfer:");
    let s1 = String::from("hello");
    println!("s1 = {}", s1);
    
    // Moving ownership from s1 to s2
    let s2 = s1;  // s1 is moved to s2, s1 is no longer valid
    println!("s2 = {}", s2);
    // println!("s1 = {}", s1); // This would cause a compile error!
    println!("Ownership of the string has been transferred from s1 to s2\n");

    // 2. Ownership with functions
    println!("2. Ownership with Functions:");
    let s3 = String::from("world");
    println!("Before function call, s3 = {}", s3);
    
    // Passing ownership to a function
    take_ownership(s3);
    // println!("s3 = {}", s3); // This would cause a compile error!
    println!("After function call, s3 is no longer valid\n");

    // 3. Ownership returned from functions
    println!("3. Ownership Returned from Functions:");
    let s4 = String::from("rust");
    println!("Before function call, s4 = {}", s4);
    
    let s5 = give_ownership(s4);  // s4 is moved to the function and s5 receives the return
    println!("After function call, s5 = {}", s5);
    // println!("s4 = {}", s4); // This would cause a compile error!
    println!("Ownership was moved to the function and returned to s5\n");

    // 4. Borrowing (reference)
    println!("4. Borrowing (References):");
    let s6 = String::from("borrowing");
    let len = calculate_length(&s6);  // &s6 creates a reference to s6
    println!("The length of '{}' is {}.", s6, len);
    println!("s6 is still valid here: {}", s6);  // s6 is still valid because we only borrowed it\n");

    // 5. Mutable borrowing
    println!("5. Mutable Borrowing:");
    let mut s7 = String::from("hello");
    println!("Before mutation: {}", s7);
    change_string(&mut s7);  // Pass a mutable reference
    println!("After mutation: {}", s7);
    println!("s7 was modified through a mutable reference\n");

    // 6. Demonstrating borrowing rules
    println!("6. Borrowing Rules:");
    let mut s8 = String::from("rules");
    let r1 = &s8;  // immutable reference
    let r2 = &s8;  // another immutable reference
    println!("r1: {}, r2: {} (multiple immutable references allowed)", r1, r2);

    // let r3 = &mut s8; // This would cause a compile error!
    // println!("{}, {}, {}", r1, r2, r3);

    let r3 = &mut s8;  // mutable reference (now immutable references r1 and r2 are out of scope)
    println!("r3: {} (mutable reference works when no immutable references exist)", r3);
}

// Function that takes ownership of a String
fn take_ownership(some_string: String) {
    println!("The function took ownership of: {}", some_string);
    // some_string goes out of scope here and is dropped
}

// Function that gives ownership of a String
fn give_ownership(some_string: String) -> String {
    // Do something with the string
    println!("Function received: {}", some_string);
    // Return ownership of the string
    some_string
}

// Function that calculates length by borrowing (not taking ownership)
fn calculate_length(s: &String) -> usize {
    // s is a reference to a String, not the String itself
    s.len()
    // s goes out of scope, but since it doesn't own the value,
    // nothing happens to the original String
}

// Function that modifies a string through a mutable reference
fn change_string(some_string: &mut String) {
    some_string.push_str(", world!");
}