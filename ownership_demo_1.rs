// Rust Ownership Demonstration

fn main() {
    // 1. Basic ownership transfer
    println!("=== Basic Ownership Transfer ===");
    let s1 = String::from("hello");
    let s2 = s1; // s1 is moved to s2, s1 is no longer valid
    
    // The following line would cause a compile error:
    // println!("{}", s1); // Error: value borrowed here after move
    
    println!("s2: {}", s2); // This works fine

    // 2. Ownership with functions
    println!("\n=== Ownership with Functions ===");
    let s3 = String::from("world");
    take_ownership(s3); // s3 is moved into the function
    
    // The following line would cause a compile error:
    // println!("{}", s3); // Error: value used here after move
    
    let x = 5;
    make_copy(x); // x is copied (not moved) because i32 implements Copy trait
    println!("x is still valid after make_copy: {}", x); // This works fine

    // 3. Returning values and ownership
    println!("\n=== Returning Values and Ownership ===");
    let s4 = String::from("hello");
    let (s5, len) = calculate_length(s4);
    println!("The length of '{}' is {}.", s5, len);

    // 4. References and borrowing
    println!("\n=== References and Borrowing ===");
    let s6 = String::from("rust");
    let len_ref = calculate_length_ref(&s6); // &s6 creates a reference to s6
    println!("The length of '{}' is {}.", s6, len_ref); // s6 is still valid
    
    // 5. Mutable references
    println!("\n=== Mutable References ===");
    let mut s7 = String::from("hello");
    println!("Before modification: {}", s7);
    change(&mut s7); // Pass a mutable reference
    println!("After modification: {}", s7);

    // 6. Multiple immutable references or one mutable reference
    println!("\n=== Borrowing Rules ===");
    let s8 = String::from("hello");
    
    // Multiple immutable references are allowed
    let r1 = &s8;
    let r2 = &s8;
    println!("r1: {}, r2: {}", r1, r2);
    
    // The following would cause a compile error (cannot have mutable and immutable references at the same time):
    // let r3 = &mut s8; // Error: cannot borrow as mutable because it's already borrowed
    
    // But this works after r1 and r2 go out of scope:
    let r3 = &mut s8;
    println!("r3: {}", r3);
}

// Function that takes ownership of a String
fn take_ownership(some_string: String) {
    println!("The string '{}' was moved into this function and will be freed at the end of the function.", some_string);
} // some_string goes out of scope and `drop` is called

// Function that takes a copy of a value that implements Copy trait
fn make_copy(some_integer: i32) {
    println!("The integer {} was copied into this function.", some_integer);
} // some_integer goes out of scope, but nothing special happens

// Function that takes ownership and returns ownership
fn calculate_length(s: String) -> (String, usize) {
    let length = s.len(); // len() returns the length of a String
    (s, length) // Return both the String and its length
}

// Function that takes a reference (borrowing)
fn calculate_length_ref(s: &String) -> usize { // s is a reference to a String
    s.len() // We can use the reference just like the original value
} // s goes out of scope, but since it doesn't have ownership, nothing happens

// Function that modifies a mutable reference
fn change(some_string: &mut String) {
    some_string.push_str(", world!"); // push_str() appends a literal to a String
}