// Rust Ownership Demonstration
// This program shows the core concepts of Rust ownership:
// 1. Each value has a single owner
// 2. When the owner goes out of scope, the value is dropped
// 3. There can only be one owner at a time

fn main() {
    // Example 1: Basic ownership
    println!("=== Example 1: Basic Ownership ===");
    {
        let s = String::from("hello"); // s is the owner of the string
        println!("Value: {}", s);
        // s goes out of scope here, and the string is automatically freed
    } // s is dropped here

    // Example 2: Moving ownership
    println!("\n=== Example 2: Moving Ownership ===");
    {
        let s1 = String::from("hello");
        let s2 = s1; // Ownership of the string is moved from s1 to s2
        
        // println!("{}", s1); // This would cause a compile error!
        // The value was moved to s2, so s1 is no longer valid
        
        println!("s2: {}", s2); // This works fine
    }

    // Example 3: Ownership with functions
    println!("\n=== Example 3: Ownership with Functions ===");
    {
        let s = String::from("hello");
        take_ownership(s); // Ownership of s is moved to the function
        
        // println!("{}", s); // This would cause a compile error!
        
        let x = 5;
        make_copy(x); // Copy type (like integers) are copied, not moved
        println!("x is still valid after function call: {}", x); // This works fine
    }

    // Example 4: Returning ownership
    println!("\n=== Example 4: Returning Ownership ===");
    {
        let s1 = String::from("hello");
        let s2 = give_ownership(s1); // Ownership is moved to s2
        println!("Received string: {}", s2);
    }

    // Example 5: Borrowing (reference)
    println!("\n=== Example 5: Borrowing (References) ===");
    {
        let s = String::from("hello");
        let len = calculate_length(&s); // Pass a reference, not ownership
        println!("The length of '{}' is {}.", s, len); // s is still valid here
    }

    // Example 6: Mutable borrowing
    println!("\n=== Example 6: Mutable Borrowing ===");
    {
        let mut s = String::from("hello");
        println!("Before modification: {}", s);
        change(&mut s); // Pass a mutable reference
        println!("After modification: {}", s);
    }
}

// Function that takes ownership of a String
fn take_ownership(some_string: String) {
    println!("Took ownership of: {}", some_string);
    // some_string goes out of scope here and is dropped
}

// Function that works with a copy (not a move)
fn make_copy(some_integer: i32) {
    println!("Got a copy of integer: {}", some_integer);
    // some_integer goes out of scope here, but since i32 implements Copy,
    // nothing special happens
}

// Function that takes ownership and returns it
fn give_ownership(some_string: String) -> String {
    // some_string is moved into this function
    println!("Got ownership, will return it: {}", some_string);
    some_string // Return ownership to the caller
}

// Function that borrows (takes a reference to) a String
fn calculate_length(s: &String) -> usize {
    // s is a reference to a String, not the owner
    s.len() // We can read the data but we don't own it
    // s goes out of scope, but since it doesn't have ownership of the data,
    // nothing happens to the original String
}

// Function that mutably borrows a string
fn change(some_string: &mut String) {
    some_string.push_str(", world"); // Modify the original string through the reference
}