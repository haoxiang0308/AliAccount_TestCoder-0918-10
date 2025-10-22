// Rust Ownership Demo
// This program demonstrates the concept of ownership in Rust

fn main() {
    // Example 1: Basic ownership
    println!("=== Example 1: Basic Ownership ===");
    {
        let s = String::from("hello"); // s is owner of the string
        println!("Value of s: {}", s);
        // s goes out of scope here and is dropped automatically
    } // s is no longer valid here

    // Example 2: Move semantics
    println!("\n=== Example 2: Move Semantics ===");
    {
        let s1 = String::from("hello");
        let s2 = s1; // s1's value is moved to s2, s1 is no longer valid
        // println!("{}", s1); // This would cause a compile error!
        println!("Value of s2: {}", s2);
    }

    // Example 3: Clone (deep copy)
    println!("\n=== Example 3: Clone (Deep Copy) ===");
    {
        let s1 = String::from("hello");
        let s2 = s1.clone(); // Creates a deep copy of s1
        println!("Value of s1: {}", s1); // Now both s1 and s2 are valid
        println!("Value of s2: {}", s2);
    }

    // Example 4: Ownership and functions
    println!("\n=== Example 4: Ownership and Functions ===");
    {
        let s = String::from("hello");
        takes_ownership(s); // s's value is moved into the function
        // println!("{}", s); // This would cause a compile error!

        let x = 5;
        makes_copy(x); // x is copied (not moved) because it's an integer
        println!("Value of x after function call: {}", x); // This works fine
    }

    // Example 5: Return values and ownership
    println!("\n=== Example 5: Return Values and Ownership ===");
    {
        let s1 = String::from("hello");
        let s2 = gives_ownership(); // Function gives ownership to s2
        let s3 = takes_and_gives_back(s1); // s1 is moved to function, then returned to s3
        
        println!("s2: {}", s2);
        println!("s3: {}", s3);
    }
}

// Function that takes ownership of a string
fn takes_ownership(some_string: String) {
    println!("String taken by function: {}", some_string);
    // some_string goes out of scope here and is dropped
}

// Function that makes a copy of an integer (Copy type)
fn makes_copy(some_integer: i32) {
    println!("Integer taken by function: {}", some_integer);
    // some_integer goes out of scope here, but since it's a Copy type, nothing special happens
}

// Function that gives ownership of a string to the caller
fn gives_ownership() -> String {
    let some_string = String::from("hello from function");
    some_string // Return value is moved to the calling function
}

// Function that takes ownership and then returns it
fn takes_and_gives_back(a_string: String) -> String {
    println!("Function received: {}", a_string);
    a_string // Return the string to the calling function
}