// Rust所有权概念演示

fn main() {
    // 1. 基本所有权示例
    println!("=== 基本所有权示例 ===");
    {
        let s1 = String::from("hello");  // s1拥有这个字符串
        println!("s1: {}", s1);
        
        let s2 = s1;  // s1的所有权转移到s2，s1不再有效
        // println!("s1: {}", s1);  // 这行会报错，因为s1不再有效
        println!("s2: {}", s2);
    } // s2在这里离开作用域并被丢弃
    
    // 2. 函数中的所有权转移
    println!("\n=== 函数中的所有权转移 ===");
    let s3 = String::from("world");
    takes_ownership(s3);  // s3的所有权转移到函数内部
    // println!("{}", s3);  // 这行会报错，因为s3的所有权已经被转移
    
    let x = 5;
    makes_copy(x);  // x是Copy类型，值被复制而不是移动
    println!("x is still accessible: {}", x);  // 这行可以正常工作
    
    // 3. 返回值和作用域
    println!("\n=== 返回值和作用域 ===");
    let s4 = gives_ownership();  // 函数返回值的所有权转移给s4
    println!("s4: {}", s4);
    
    let s5 = String::from("hello");
    let s6 = takes_and_gives_back(s5);  // s5的所有权转移给函数，然后返回值的所有权转移给s6
    println!("s6: {}", s6);
    
    // 4. 引用和借用
    println!("\n=== 引用和借用 ===");
    let s7 = String::from("hello");
    let len = calculate_length(&s7);  // 传递s7的引用，不转移所有权
    println!("The length of '{}' is {}.", s7, len);  // s7仍然有效
    
    // 5. 可变引用
    println!("\n=== 可变引用 ===");
    let mut s8 = String::from("hello");
    println!("Before change: {}", s8);
    change(&mut s8);  // 传递可变引用
    println!("After change: {}", s8);
    
    // 6. 悬垂引用（注释掉这部分，因为会产生编译错误）
    // println!("\n=== 演示悬垂引用（编译错误）===");
    // let reference_to_nothing = dangle();  // 这会产生编译错误
}

// 函数获取所有权
fn takes_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string在这里离开作用域并被丢弃
}

// 函数处理Copy类型（不会转移所有权）
fn makes_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
    // some_integer在这里离开作用域，但因为i32实现了Copy，所以只是复制
}

// 函数返回值，转移所有权
fn gives_ownership() -> String {
    let some_string = String::from("hello from function");
    some_string  // 返回值的所有权转移给调用者
}

// 函数接收所有权并返回所有权
fn takes_and_gives_back(a_string: String) -> String {
    a_string  // 返回所有权给调用者
}

// 使用引用（借用）而不获取所有权
fn calculate_length(s: &String) -> usize {
    s.len()  // s是引用，不拥有值，所以不会在离开作用域时被丢弃
}

// 使用可变引用修改值
fn change(some_string: &mut String) {
    some_string.push_str(", world!");
}

// 这个函数会产生编译错误，因为它试图返回一个悬垂引用
// fn dangle() -> &String {
//     let s = String::from("hello");
//     &s  // s将在函数结束时离开作用域，返回对它的引用会导致悬垂指针
// }
// 正确的写法是返回String而不是引用
fn no_dangle() -> String {
    let s = String::from("hello");
    s  // 返回String的所有权，而不是引用
}