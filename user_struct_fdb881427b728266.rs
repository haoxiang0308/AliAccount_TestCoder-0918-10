/// Структура, представляющая пользователя
struct User {
    /// Имя пользователя
    name: String,
    /// Возраст пользователя
    age: u32,
}

fn main() {
    // Пример создания экземпляра структуры
    let user = User {
        name: String::from("Иван"),
        age: 30,
    };
    
    println!("Пользователь: {}, возраст: {}", user.name, user.age);
}