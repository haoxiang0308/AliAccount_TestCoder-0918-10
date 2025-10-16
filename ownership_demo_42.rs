// Rust Ownership Concepts Demonstration

fn main() {
    println!("=== Rust Ownership Concepts Demo ===\n");

    // 1. Basic ownership transfer
    println!("1. Basic Ownership Transfer:");
    let s1 = String::from("hello");
    println!("s1 = {}", s1);

    let s2 = s1; // Ownership is moved from s1 to s2
    // println!("s1 = {}", s1); // This would cause a compile error!
    println!("s2 = {}", s2);
    println!("Ownership moved from s1 to s2\n");

    // 2. Ownership with functions
    println!("2. Ownership with Functions:");
    let s3 = String::from("world");
    println!("Before function call, s3 = {}", s3);
    
    take_ownership(s3); // s3's ownership is moved to the function
    // println!("s3 = {}", s3); // This would cause a compile error!

    let s4 = String::from("hello again");
    println!("\nBefore function call, s4 = {}", s4);
    let s4 = give_ownership(s4); // Ownership is moved and returned
    println!("After function call, s4 = {}", s4);

    // 3. Borrowing (reference)
    println!("\n3. Borrowing (References):");
    let s5 = String::from("borrowed");
    println!("Original string: {}", s5);
    let len = calculate_length(&s5); // Borrowing s5 without taking ownership
    println!("Length of '{}' is {} characters", s5, len);

    // 4. Mutable borrowing
    println!("\n4. Mutable Borrowing:");
    let mut s6 = String::from("hello");
    println!("Before mutation: {}", s6);
    change_string(&mut s6); // Mutable borrow
    println!("After mutation: {}", s6);

    // 5. Demonstrating borrowing rules
    println!("\n5. Borrowing Rules:");
    let mut s7 = String::from("rules");
    let r1 = &s7; // immutable reference
    let r2 = &s7; // another immutable reference
    println!("r1 and r2 are valid: {}, {}", r1, r2);

    // let r3 = &mut s7; // This would cause a compile error!
    // println!("{} {} {}", r1, r2, r3);

    let r3 = &mut s7; // mutable reference (this is fine now, r1 and r2 are out of scope)
    println!("r3 is now valid: {}", r3);
}

// Function that takes ownership of a string
fn take_ownership(some_string: String) {
    println!("Took ownership of: {}", some_string);
    // some_string goes out of scope here and is dropped
}

// Function that takes a string and returns ownership
fn give_ownership(mut some_string: String) -> String {
    some_string.push_str(" (ownership returned)");
    some_string // Return ownership to caller
}

// Function that borrows a string (takes a reference)
fn calculate_length(s: &String) -> usize {
    s.len() // s is dropped here, but ownership is not transferred
}

// Function that mutably borrows a string
fn change_string(s: &mut String) {
    s.push_str(", world!");
    // s is dropped here, but ownership was not transferred
}