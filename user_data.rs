use std::fs::File;
use std::io::Write;

// Определяем структуру User с полями имя и возраст
struct User {
    name: String,
    age: u32,
}

fn main() {
    // Создаем экземпляр структуры User
    let user = User {
        name: String::from("John Doe"),
        age: 25,
    };

    // Генерируем случайное имя файла с использованием времени
    let timestamp = std::time::SystemTime::now()
        .duration_since(std::time::UNIX_EPOCH)
        .expect("Time went backwards")
        .as_nanos();
    
    let filename = format!("user_{}.json", timestamp);

    // Создаем строку с данными в формате JSON
    let json_content = format!(r#"{{"name": "{}", "age": {}}}"#, user.name, user.age);
    
    // Записываем данные в файл
    let mut file = File::create(&filename).expect("Unable to create file");
    file.write_all(json_content.as_bytes()).expect("Unable to write data to file");
    
    println!("User data saved to file: {}", filename);
}