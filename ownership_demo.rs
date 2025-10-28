// Rust所有权概念演示

fn main() {
    // 1. 基本所有权转移示例
    println!("=== 基本所有权转移 ===");
    let s1 = String::from("hello");
    let s2 = s1;  // s1的所有权转移到s2，s1不再有效
    // println!("{}", s1);  // 这行会报错，因为s1的所有权已经转移
    println!("s2: {}", s2);

    // 2. 函数参数的所有权转移
    println!("\n=== 函数参数的所有权转移 ===");
    let s3 = String::from("world");
    take_ownership(s3);  // s3的所有权转移到函数内部
    // println!("{}", s3);  // 这行会报错，因为s3的所有权已经转移
    
    let x = 5;
    make_copy(x);  // x是Copy类型，值被复制而不是移动
    println!("x is still available: {}", x);  // x仍然可用

    // 3. 函数返回值的所有权
    println!("\n=== 函数返回值的所有权 ===");
    let s4 = gives_ownership();  // 函数返回值的所有权转移给s4
    let s5 = String::from("hello");
    let s6 = takes_and_gives_back(s5);  // s5的所有权转移给函数，然后返回值的所有权转移给s6
    println!("s4: {}, s6: {}", s4, s6);

    // 4. 引用和借用
    println!("\n=== 引用和借用 ===");
    let s7 = String::from("hello");
    let len = calculate_length(&s7);  // 传递s7的引用，不转移所有权
    println!("The length of '{}' is {}.", s7, len);  // s7仍然可用

    // 5. 可变引用
    println!("\n=== 可变引用 ===");
    let mut s8 = String::from("hello");
    println!("Before change: {}", s8);
    change(&mut s8);  // 传递可变引用
    println!("After change: {}", s8);

    // 6. 悬垂引用演示（被Rust阻止）
    println!("\n=== 悬垂引用（被阻止） ===");
    let reference_to_nothing = dangle();  // 这会返回一个悬垂指针，但Rust不允许
    println!("Returned string: {}", reference_to_nothing);
}

fn take_ownership(some_string: String) {
    println!("Received string: {}", some_string);
} // some_string在此处离开作用域并被丢弃

fn make_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
} // some_integer在此处离开作用域，但因为i32实现了Copy trait，所以只是复制

fn gives_ownership() -> String {
    let some_string = String::from("hello");
    some_string  // 返回值的所有权转移给调用者
}

fn takes_and_gives_back(a_string: String) -> String {
    a_string  // 接收所有权，然后返回所有权给调用者
}

fn calculate_length(s: &String) -> usize {  // s是String的引用
    s.len()  // 不会获取所有权，只是借用
} // 引用s在此处离开作用域，但不释放引用的数据

fn change(some_string: &mut String) {
    some_string.push_str(", world");
}

// 这个函数演示了Rust如何防止悬垂引用
fn dangle() -> String {
    let s = String::from("hello");
    s  // 返回String的所有权，而不是返回悬垂引用
}