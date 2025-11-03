// Rust Ownership Demo
// This program demonstrates the core concepts of Rust ownership:
// 1. Each value has a single owner
// 2. When the owner goes out of scope, the value is dropped
// 3. There can only be one owner at a time

fn main() {
    // Example 1: Basic ownership transfer
    println!("=== Example 1: Basic ownership transfer ===");
    let s1 = String::from("hello");
    println!("s1: {}", s1);
    
    // Moving ownership from s1 to s2
    let s2 = s1; // s1 is moved to s2, s1 is no longer valid
    println!("s2: {}", s2);
    // println!("s1: {}", s1); // This would cause a compile error!
    
    // Example 2: Ownership with functions
    println!("\n=== Example 2: Ownership with functions ===");
    let s3 = String::from("world");
    println!("s3 before function call: {}", s3);
    
    take_ownership(s3); // s3's ownership is moved to the function
    // println!("s3 after function call: {}", s3); // This would cause a compile error!
    
    // Example 3: Returning ownership
    println!("\n=== Example 3: Returning ownership ===");
    let s4 = String::from("rust");
    println!("s4 before function: {}", s4);
    
    let s5 = return_ownership(s4); // Ownership is moved to return value
    println!("s5 after function: {}", s5);
    // s4 is no longer valid here
    
    // Example 4: References (borrowing)
    println!("\n=== Example 4: References (borrowing) ===");
    let s6 = String::from("ownership");
    println!("s6 before borrowing: {}", s6);
    
    let len = calculate_length(&s6); // Borrowing s6 without taking ownership
    println!("The length of '{}' is {}.", s6, len); // s6 is still valid here
    
    // Example 5: Mutable references
    println!("\n=== Example 5: Mutable references ===");
    let mut s7 = String::from("hello");
    println!("s7 before mutation: {}", s7);
    
    change_string(&mut s7); // Borrowing mutably
    println!("s7 after mutation: {}", s7);
    
    // Example 6: Multiple immutable references or one mutable reference
    println!("\n=== Example 6: Reference rules ===");
    let mut s8 = String::from("reference");
    
    // Multiple immutable references are allowed
    let r1 = &s8;
    let r2 = &s8;
    println!("r1: {}, r2: {}", r1, r2);
    
    // Now a mutable reference (this would cause an error if r1 and r2 were still in scope)
    let r3 = &mut s8;
    println!("r3: {}", r3);
}

// Function that takes ownership of a String
fn take_ownership(some_string: String) {
    println!("The string value '{}' is now owned by the function and will be dropped when the function ends.", some_string);
} // some_string goes out of scope and is dropped

// Function that returns ownership of a String
fn return_ownership(some_string: String) -> String {
    println!("Function received: {}", some_string);
    some_string // Return ownership to the caller
}

// Function that borrows a reference to a String (doesn't take ownership)
fn calculate_length(s: &String) -> usize {
    s.len() // s is a reference so it doesn't get dropped when the function ends
}

// Function that mutably borrows a String
fn change_string(s: &mut String) {
    s.push_str(", world!"); // This is allowed because we have a mutable reference
}