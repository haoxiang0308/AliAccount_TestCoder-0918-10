fn main() {
    // 演示所有权的基本概念
    println!("=== Rust 所有权演示 ===");

    // 1. 基本所有权转移
    let s1 = String::from("hello");
    let s2 = s1;  // s1的所有权转移到s2，s1现在无效
    
    // println!("{}", s1);  // 这行会报错，因为s1的所有权已被转移
    println!("s2 = {}", s2);

    // 2. 函数中的所有权
    let s3 = String::from("world");
    take_ownership(s3);  // s3的所有权转移到函数内
    // println!("{}", s3);  // 这行会报错，因为s3的所有权已被转移

    let x = 5;
    make_copy(x);  // 基本类型实现了Copy trait，所以不会转移所有权
    println!("x is still usable: {}", x);  // 这行可以正常工作

    // 3. 返回值的所有权
    let s4 = gives_ownership();  // 函数返回所有权给s4
    let s5 = String::from("test");
    let s6 = takes_and_gives_back(s5);  // 传入s5，函数返回所有权给s6
    println!("s4 = {}, s6 = {}", s4, s6);

    // 4. 引用和借用
    let s7 = String::from("hello");
    let len = calculate_length(&s7);  // 传递引用，不转移所有权
    println!("The length of '{}' is {}.", s7, len);

    // 5. 可变引用
    let mut s8 = String::from("hello");
    change(&mut s8);  // 传递可变引用
    println!("s8 after change: {}", s8);

    // 6. 垂直作用域中的所有权
    {
        let s9 = String::from("inner scope");
        println!("s9 in inner scope: {}", s9);
    }  // s9在这里离开作用域并被丢弃

    println!("Exiting main function...");
}

// 函数获取所有权
fn take_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string在这里离开作用域，其值被丢弃(drop)
}

// 函数复制值（对于实现了Copy trait的类型）
fn make_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
    // some_integer在这里离开作用域，但因为是Copy类型，所以不会移动
}

// 函数返回所有权
fn gives_ownership() -> String {
    let some_string = String::from("hello from function");
    some_string  // 返回字符串的所有权
}

// 函数接收所有权并返回所有权
fn takes_and_gives_back(a_string: String) -> String {
    a_string  // 返回传入的字符串的所有权
}

// 计算字符串长度，使用引用（借用）
fn calculate_length(s: &String) -> usize {
    s.len()  // s是引用，不拥有所有权，所以不会在函数结束时被丢弃
}

// 修改字符串，使用可变引用
fn change(some_string: &mut String) {
    some_string.push_str(", world");
    // 不需要返回，因为使用了可变引用
}