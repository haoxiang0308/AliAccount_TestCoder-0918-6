// Rust Ownership Demo
// This code demonstrates Rust's ownership system which ensures memory safety without garbage collection

fn main() {
    // 1. Each value in Rust has a variable that's called its owner
    let s1 = String::from("hello");
    println!("s1: {}", s1);

    // 2. There can only be one owner at a time
    // When we transfer ownership, the original variable becomes invalid (moved)
    let s2 = s1; // s1 is moved to s2, s1 is no longer valid
    // println!("s1: {}", s1); // This would cause a compile-time error!
    println!("s2: {}", s2);

    // 3. When the owner goes out of scope, the value will be dropped
    // The String is automatically cleaned up when s2 goes out of scope
    
    demonstrate_ownership();
    demonstrate_clone();
    demonstrate_function_ownership();
}

fn demonstrate_ownership() {
    println!("\n--- Demonstrating Ownership ---");
    
    let s = String::from("world");
    let len = calculate_length(s); // s is moved into the function
    // println!("s: {}", s); // This would cause a compile error since s was moved
    println!("Length: {}", len);
}

fn calculate_length(s: String) -> usize {
    // s comes into scope
    s.len()
    // Here, s goes out of scope and `drop` is called. The memory is freed.
    // Since s is owned by this function, the caller can't use the original value anymore
}

fn demonstrate_clone() {
    println!("\n--- Demonstrating Clone (Deep Copy) ---");
    
    let s1 = String::from("hello");
    let s2 = s1.clone(); // Deep copy - both s1 and s2 are valid
    println!("s1: {}, s2: {}", s1, s2);
}

fn demonstrate_function_ownership() {
    println!("\n--- Demonstrating Function Ownership ---");
    
    let s = String::from("hello");
    
    // Passing ownership to a function
    take_ownership(s);
    // s is no longer valid here
    
    let x = 5; // i32 is Copy type, so it behaves differently
    make_copy(x);
    println!("x is still valid after function call: {}", x); // x is still valid
}

fn take_ownership(some_string: String) {
    println!("some_string: {}", some_string);
    // some_string goes out of scope here, but it was moved from the caller,
    // so the memory is freed
}

fn make_copy(some_integer: i32) {
    // i32 implements the Copy trait, so the value is copied instead of moved
    println!("some_integer: {}", some_integer);
    // some_integer goes out of scope, but since it's Copy, nothing special happens
}