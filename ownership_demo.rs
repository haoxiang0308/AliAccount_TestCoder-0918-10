// Rust所有权概念演示

fn main() {
    // 1. 所有权基础 - 变量绑定
    let s1 = String::from("hello");
    println!("s1: {}", s1);

    // 2. 移动语义 - 当我们将s1赋值给s2时，s1的所有权被移动到s2
    let s2 = s1;  // s1的所有权被移动到s2，s1不再有效
    // println!("s1: {}", s1);  // 这行会报错，因为s1不再有效
    println!("s2: {}", s2);

    // 3. 克隆 - 创建数据的深拷贝
    let s3 = s2.clone();
    println!("s2: {}, s3: {}", s2, s3);

    // 4. 函数中的所有权
    let s4 = String::from("world");
    take_ownership(s4);  // s4的所有权被移动到函数中
    // println!("{}", s4);  // 这行会报错，因为s4的所有权已被移动

    let s5 = String::from("rust");
    let s6 = gives_ownership(s5);  // s5的所有权被移动到函数并返回给s6
    println!("s6: {}", s6);

    // 5. 引用和借用
    let len = calculate_length(&s6);  // 传递s6的引用，不转移所有权
    println!("The length of '{}' is {}.", s6, len);

    // 6. 可变引用
    let mut s7 = String::from("hello");
    println!("Before change: {}", s7);
    change(&mut s7);  // 传递可变引用
    println!("After change: {}", s7);
}

// 函数获取所有权
fn take_ownership(some_string: String) {
    println!("Taking ownership of: {}", some_string);
    // some_string在这里离开作用域，值被丢弃
}

// 函数返回所有权
fn gives_ownership(some_string: String) -> String {
    some_string  // 返回String，所有权转移给调用者
}

// 函数借用引用，不获取所有权
fn calculate_length(s: &String) -> usize {
    s.len()  // 返回长度，但不获取所有权
}

// 修改可变引用
fn change(some_string: &mut String) {
    some_string.push_str(", world!");
}