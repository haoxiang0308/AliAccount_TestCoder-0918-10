// Rust Ownership Demo
// This program demonstrates the core concepts of ownership in Rust:
// 1. Each value has a single owner
// 2. When the owner goes out of scope, the value is dropped
// 3. There can only be one owner at a time

fn main() {
    println!("=== Rust Ownership Demo ===\n");

    // Example 1: Basic ownership
    println!("1. Basic ownership:");
    let s1 = String::from("Hello");  // s1 owns the string data
    println!("s1 = {}", s1);
    
    // Moving ownership from s1 to s2
    let s2 = s1;  // Ownership is moved from s1 to s2, s1 is no longer valid
    // println!("s1 = {}", s1);  // This would cause a compile error!
    println!("s2 = {}", s2);
    println!("After move, s1 is no longer valid\n");

    // Example 2: Ownership with functions
    println!("2. Ownership with functions:");
    let s3 = String::from("World");
    println!("Before function call, s3 = {}", s3);
    
    // Passing ownership to a function
    take_ownership(s3);
    // println!("s3 = {}", s3);  // This would cause a compile error!
    println!("After function call, s3 is no longer valid\n");

    // Example 3: Ownership returned from functions
    println!("3. Ownership returned from functions:");
    let s4 = String::from("Rust");
    println!("Before function, s4 = {}", s4);
    
    let s5 = return_ownership(s4);  // s4's ownership is moved to the function, then returned to s5
    println!("After function, s5 = {}", s5);
    // println!("s4 = {}", s4);  // This would cause a compile error!
    println!("s4 is no longer valid, ownership transferred to s5\n");

    // Example 4: Copy types (not moved)
    println!("4. Copy types (not moved):");
    let x = 5;
    let y = x;  // Integer implements Copy, so x is copied to y, not moved
    println!("x = {}, y = {} (both are valid because integers are copied, not moved)", x, y);
    
    // Example 5: Borrowing to avoid transferring ownership
    println!("\n5. Borrowing to avoid transferring ownership:");
    let s6 = String::from("Borrowing example");
    let len = calculate_length(&s6);  // Pass a reference instead of transferring ownership
    println!("The length of '{}' is {} characters", s6, len);  // s6 is still valid here
}

// Function that takes ownership of a string
fn take_ownership(some_string: String) {
    println!("Function took ownership of: {}", some_string);
    // some_string goes out of scope here and is dropped
}

// Function that returns ownership of a string
fn return_ownership(some_string: String) -> String {
    println!("Function received ownership of: {}", some_string);
    // Return ownership of the string back to the caller
    some_string
}

// Function that borrows a string (takes a reference)
fn calculate_length(s: &String) -> usize {
    // s is a reference to a String, not the owner
    s.len()  // We can use s here but don't own it
}  // s goes out of scope, but since we don't own the value, nothing happens