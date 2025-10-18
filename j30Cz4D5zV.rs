// Rust所有权概念演示

fn main() {
    // 1. 基本所有权转移示例
    println!("=== 基本所有权转移 ===");
    let s1 = String::from("hello");
    let s2 = s1;  // s1的所有权转移到s2，s1不再有效
    // println!("{}", s1);  // 这行代码会报错，因为s1的所有权已经被转移
    println!("s2: {}", s2);

    // 2. 函数所有权转移示例
    println!("\n=== 函数所有权转移 ===");
    let s3 = String::from("world");
    takes_ownership(s3);  // s3的所有权转移到函数内部
    // println!("{}", s3);  // 这行代码会报错，因为s3的所有权已经被转移

    let x = 5;
    makes_copy(x);  // x是Copy类型，值被复制而不是移动
    println!("x is still available: {}", x);  // x仍然可用

    // 3. 返回值所有权转移示例
    println!("\n=== 返回值所有权转移 ===");
    let s4 = gives_ownership();  // 函数返回值的所有权转移给s4
    let s5 = String::from("test");
    let s6 = takes_and_gives_back(s5);  // 所有权转移给函数，然后返回给s6
    println!("s4: {}, s6: {}", s4, s6);

    // 4. 引用和借用示例
    println!("\n=== 引用和借用 ===");
    let s7 = String::from("hello");
    let len = calculate_length(&s7);  // 传递s7的引用，不转移所有权
    println!("The length of '{}' is {}.", s7, len);  // s7仍然可用

    // 5. 可变引用示例
    println!("\n=== 可变引用 ===");
    let mut s8 = String::from("hello");
    println!("Before change: {}", s8);
    change(&mut s8);  // 传递可变引用
    println!("After change: {}", s8);

    // 6. 悬垂引用示例（被阻止）
    println!("\n=== 悬垂引用（被Rust阻止） ===");
    // let reference_to_nothing = dangle();  // 这行代码会报错
    let reference_to_something = no_dangle();
    println!("Got reference: {}", reference_to_something);
}

// 函数获取所有权
fn takes_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string在这里离开作用域，调用drop函数，内存被释放
}

// 函数进行复制（对于实现了Copy trait的类型）
fn makes_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
    // some_integer在这里离开作用域，但因为是Copy类型，所以不会发生任何特殊的事情
}

// 函数返回值转移所有权
fn gives_ownership() -> String {
    let some_string = String::from("hello from function");
    some_string  // 返回值的所有权转移给调用者
}

// 函数获取并返回所有权
fn takes_and_gives_back(a_string: String) -> String {
    a_string  // 返回传入的值的所有权给调用者
}

// 使用引用（借用）计算长度，不获取所有权
fn calculate_length(s: &String) -> usize {
    s.len()  // s是引用，不拥有所有权，所以不会在离开作用域时清理内存
}

// 修改可变引用
fn change(some_string: &mut String) {
    some_string.push_str(", world!");
}

// 悬垂引用示例（被阻止）
// fn dangle() -> &String {  // 错误：返回值需要一个生命周期参数
//     let s = String::from("hello");
//     &s  // s在函数结束时离开作用域，s的内容被删除，返回悬垂引用
// }  // 编译器会阻止这种错误

// 正确的版本：返回所有权而不是引用
fn no_dangle() -> String {
    let s = String::from("hello");
    s  // 返回String的所有权，而不是引用
}