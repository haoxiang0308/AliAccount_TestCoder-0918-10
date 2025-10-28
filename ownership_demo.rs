// Rust所有权概念演示

fn main() {
    // 1. 基本所有权转移
    println!("=== 基本所有权转移 ===");
    let s1 = String::from("hello");
    let s2 = s1;  // s1的所有权转移到s2，s1不再有效
    // println!("{}", s1);  // 这行会报错，因为s1的所有权已被转移
    println!("s2: {}", s2);

    // 2. 函数参数的所有权转移
    println!("\n=== 函数参数的所有权转移 ===");
    let s3 = String::from("world");
    take_ownership(s3);  // s3的所有权转移到函数内部
    // println!("{}", s3);  // 这行会报错，因为s3的所有权已被转移
    
    // 3. 返回值的所有权转移
    println!("\n=== 返回值的所有权转移 ===");
    let s4 = gives_ownership();
    println!("从函数返回的字符串: {}", s4);
    
    // 4. 引用和借用（避免所有权转移）
    println!("\n=== 引用和借用 ===");
    let s5 = String::from("借用示例");
    let len = calculate_length(&s5);  // 传递s5的引用，而不是所有权
    println!("字符串 '{}' 的长度是 {}", s5, len);  // s5仍然有效
    
    // 5. 可变引用
    println!("\n=== 可变引用 ===");
    let mut s6 = String::from("可变引用");
    println!("修改前: {}", s6);
    modify_string(&mut s6);  // 传递可变引用
    println!("修改后: {}", s6);
    
    // 6. 悬垂引用示例（注释掉会出错的代码）
    println!("\n=== 悬垂引用（避免错误） ===");
    // let reference_to_nothing = dangle();  // 这会导致悬垂引用错误
    let correct_string = no_dangle();  // 正确的写法
    println!("正确的函数返回: {}", correct_string);
    
    // 7. 多个不可变引用或单个可变引用
    println!("\n=== 引用规则 ===");
    let mut s7 = String::from("引用规则");
    
    // 多个不可变引用是允许的
    let r1 = &s7;
    let r2 = &s7;
    println!("r1: {}, r2: {}", r1, r2);
    
    // 现在可以创建一个可变引用（在不可变引用的作用域结束后）
    let r3 = &mut s7;
    println!("r3(可变): {}", r3);
}

fn take_ownership(some_string: String) {
    println!("接收的字符串: {}", some_string);
    // some_string在此处离开作用域并被丢弃
}

// 3. 返回值的所有权转移
fn gives_ownership() -> String {
    let some_string = String::from("hello from function");
    some_string  // 返回值的所有权转移给调用者
}

// 4. 引用和借用（避免所有权转移）
fn calculate_length(s: &String) -> usize {  // s是String的引用
    s.len()
}

// 5. 可变引用示例
fn modify_string(s: &mut String) {
    s.push_str(", world!");
}

// 6. 演示悬垂引用问题
// fn dangle() -> &String {  // 错误：返回对局部变量的引用
//     let s = String::from("hello");
//     &s  // s在函数结束时被销毁，返回其引用会导致悬垂指针
// }

fn no_dangle() -> String {  // 正确：返回所有权
    let s = String::from("hello");
    s  // 将所有权返回给调用者
}