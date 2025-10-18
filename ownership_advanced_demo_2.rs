// Advanced Rust Ownership Demonstration

fn main() {
    // Demonstrating more complex ownership scenarios
    
    println!("=== String Slicing and Ownership ===");
    let my_string = String::from("Hello, world!");
    
    // Creating a slice (doesn't take ownership)
    let slice = &my_string[0..5];
    println!("Slice: {}", slice);
    println!("Original string still exists: {}", my_string);
    
    println!("\n=== Cloning for Multiple Owners ===");
    let s1 = String::from("data");
    let s2 = s1.clone(); // Explicitly create a deep copy
    
    println!("s1: {}", s1); // Still valid because of clone
    println!("s2: {}", s2); // Contains the same data
    
    println!("\n=== Ownership in Loops ===");
    let v = vec![String::from("a"), String::from("b"), String::from("c")];
    
    // Moving values out of vector
    for s in v {
        println!("Processing: {}", s);
    }
    // v is no longer accessible here because ownership was transferred to 's' in the loop
    
    // To avoid moving values, we can iterate over references:
    let v2 = vec![String::from("x"), String::from("y"), String::from("z")];
    for s in &v2 {  // Note the & here
        println!("Peeking at: {}", s);
    }
    // Now v2 is still valid
    println!("v2 still exists and has {} elements", v2.len());
    
    println!("\n=== Functions Returning Ownership ===");
    let returned_string = give_ownership();
    println!("Got ownership of: {}", returned_string);
    
    let returned_string2 = take_and_give_back(returned_string); // returned_string is moved here
    println!("Got modified string: {}", returned_string2);
    
    // The original returned_string is no longer valid after the move
    
    println!("\n=== Borrowing with Mutable and Immutable References ===");
    let mut s = String::from("initial");
    let len = get_length(&s); // immutable borrow
    
    // Now we can modify with a mutable borrow
    add_to_string(&mut s);
    println!("After adding: {}", s);
    
    println!("\n=== Dangling References Prevention ===");
    // The following function would cause a compile error if uncommented:
    // let dangling = dangle(); // Error: borrowed value does not live long enough
    
    println!("Rust prevents dangling references at compile time!");
}

// Function that gives ownership to the caller
fn give_ownership() -> String {
    let some_string = String::from("I am owned by the function");
    some_string // Move some_string to the calling function
}

// Function that takes and returns ownership
fn take_and_give_back(a_string: String) -> String {
    a_string + " - modified"
}

// Function that only borrows (immutable reference)
fn get_length(s: &String) -> usize {
    s.len()
}

// Function that mutably borrows
fn add_to_string(s: &mut String) {
    s.push_str(" - appended");
}

// This function would cause a compile error (demonstrates dangling reference prevention)
// fn dangle() -> &String {  // Error: missing lifetime specifier
//     let s = String::from("hello");
//     &s  // s goes out of scope, so the reference would point to deallocated memory
// }  // Rust prevents this at compile time!