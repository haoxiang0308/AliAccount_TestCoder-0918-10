// Rust所有权概念演示

fn main() {
    // 1. 基本所有权转移
    println!("=== 基本所有权转移 ===");
    let s1 = String::from("hello");
    let s2 = s1;  // s1的所有权转移到s2，s1不再有效
    // println!("{}", s1);  // 这行会报错，因为s1的所有权已经转移
    println!("s2: {}", s2);

    // 2. 函数参数的所有权转移
    println!("\n=== 函数参数的所有权转移 ===");
    let s3 = String::from("world");
    takes_ownership(s3);  // s3的所有权转移到函数内部
    // println!("{}", s3);  // 这行会报错，因为s3的所有权已经转移
    
    let x = 5;
    makes_copy(x);  // x是Copy类型，值被复制而不是移动
    println!("x is still valid: {}", x);  // 这行可以正常执行

    // 3. 返回值的所有权转移
    println!("\n=== 返回值的所有权转移 ===");
    let s4 = gives_ownership();  // 函数返回值的所有权转移给s4
    println!("s4: {}", s4);
    
    let s5 = String::from("hello");
    let s6 = takes_and_gives_back(s5);  // s5的所有权转移给函数，然后返回值的所有权转移给s6
    println!("s6: {}", s6);

    // 4. 引用和借用
    println!("\n=== 引用和借用 ===");
    let s7 = String::from("hello");
    let len = calculate_length(&s7);  // 通过引用借用s7，不转移所有权
    println!("The length of '{}' is {}.", s7, len);  // s7仍然有效

    // 5. 可变引用
    println!("\n=== 可变引用 ===");
    let mut s8 = String::from("hello");
    println!("Before change: {}", s8);
    change(&mut s8);  // 通过可变引用修改值
    println!("After change: {}", s8);

    // 6. 悬垂引用演示（被Rust阻止）
    println!("\n=== 悬垂引用（编译错误示例） ===");
    println!("// 以下代码会导致编译错误:");
    println!("// fn dangle() -> &String {{");
    println!("//     let s = String::from(\"hello\");");
    println!("//     &s  // s在函数结束时被释放，返回悬垂引用");
    println!("// }}");
}

// 函数获取String的所有权
fn takes_ownership(some_string: String) {
    println!("some_string: {}", some_string);
    // some_string在这里离开作用域，其内存被释放
}

// 函数获取Copy类型值的副本
fn makes_copy(some_integer: i32) {
    println!("some_integer: {}", some_integer);
    // some_integer在这里离开作用域，但因为是Copy类型，不会发生任何特殊事情
}

// 函数返回String的所有权
fn gives_ownership() -> String {
    let some_string = String::from("hello");
    some_string  // 返回值的所有权转移给调用者
}

// 函数接收所有权然后返回所有权
fn takes_and_gives_back(a_string: String) -> String {
    a_string  // 返回传入值的所有权
}

// 函数通过引用获取值，不获取所有权
fn calculate_length(s: &String) -> usize {
    s.len()  // 通过引用访问，不拥有所有权
}  // s离开作用域，但因为不拥有它，所以不释放任何东西

// 函数通过可变引用修改值
fn change(some_string: &mut String) {
    some_string.push_str(", world");
}  // 引用离开作用域