// Rust Ownership Demonstration
// This file demonstrates the core ownership concepts in Rust

fn main() {
    // 1. Ownership basics
    println!("=== Ownership Basics ===");
    let s1 = String::from("hello");
    let s2 = s1; // s1 is moved to s2, s1 is no longer valid
    // println!("{}", s1); // This would cause a compile error!
    println!("s2: {}", s2);

    // 2. Function ownership transfer
    println!("\n=== Function Ownership Transfer ===");
    let s3 = String::from("world");
    take_ownership(s3); // s3 is moved into the function
    // println!("{}", s3); // This would cause a compile error!

    let x = 5;
    make_copy(x); // x is copied (i32 implements Copy trait)
    println!("x is still valid after make_copy: {}", x); // This works fine

    // 3. Return values and scope
    println!("\n=== Return Values and Scope ===");
    let s4 = gives_ownership(); // Function returns ownership
    let s5 = String::from("hello");
    let s6 = takes_and_gives_back(s5); // Takes and returns ownership
    println!("s4: {}, s6: {}", s4, s6);
    
    // 4. References and borrowing
    println!("\n=== References and Borrowing ===");
    let s7 = String::from("hello");
    let len = calculate_length(&s7); // Borrow s7 without taking ownership
    println!("The length of '{}' is {}.", s7, len); // s7 is still valid here

    // 5. Mutable references
    println!("\n=== Mutable References ===");
    let mut s8 = String::from("hello");
    println!("Before change: {}", s8);
    change(&mut s8); // Borrow mutably
    println!("After change: {}", s8);

    // 6. Multiple immutable references OR one mutable reference (but not both)
    println!("\n=== Reference Rules ===");
    let mut s9 = String::from("hello");
    
    // Multiple immutable references are allowed
    let r1 = &s9;
    let r2 = &s9;
    println!("r1: {}, r2: {}", r1, r2);
    
    // Now we can create a mutable reference (after immutable references go out of scope)
    let r3 = &mut s9;
    println!("r3: {}", r3);
}

// Function that takes ownership of a String
fn take_ownership(some_string: String) {
    println!("Received ownership of: {}", some_string);
    // some_string goes out of scope here and is dropped
}

// Function that works with a copy (for types that implement Copy trait)
fn make_copy(some_integer: i32) {
    println!("Received a copy of integer: {}", some_integer);
    // some_integer goes out of scope, but since i32 implements Copy, nothing special happens
}

// Function that gives ownership back to caller
fn gives_ownership() -> String {
    let some_string = String::from("hello from function");
    some_string // Return ownership to caller
}

// Function that takes ownership and then returns it
fn takes_and_gives_back(a_string: String) -> String {
    a_string // Return ownership to caller
}

// Function that borrows a reference (doesn't take ownership)
fn calculate_length(s: &String) -> usize {
    s.len() // s is a reference, so it doesn't take ownership
} // s goes out of scope, but since it doesn't have ownership, nothing happens

// Function that takes a mutable reference
fn change(some_string: &mut String) {
    some_string.push_str(", world"); // Modify the original string
} // The mutable reference goes out of scope here