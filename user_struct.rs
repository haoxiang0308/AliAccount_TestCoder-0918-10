use std::fs::File;
use std::io::Write;
use serde::{Serialize, Deserialize};
use serde_json;
use rand;

#[derive(Serialize, Deserialize, Debug)]
struct User {
    name: String,
    age: u32,
}

fn main() {
    // Создаем экземпляр структуры User
    let user = User {
        name: String::from("Алексей"),
        age: 30,
    };

    // Генерируем случайное имя файла
    let random_filename = generate_random_filename();
    
    // Сохраняем структуру в файл
    let json_data = serde_json::to_string(&user).expect("Serialization failed");
    let mut file = File::create(&random_filename).expect("File creation failed");
    file.write_all(json_data.as_bytes()).expect("Write failed");
    
    println!("Структура пользователя сохранена в файл: {}", random_filename);
}

// Функция для генерации случайного имени файла
fn generate_random_filename() -> String {
    use std::time::{SystemTime, UNIX_EPOCH};
    use rand::Rng;
    
    let mut rng = rand::thread_rng();
    let random_suffix: u64 = rng.gen::<u64>();
    let timestamp = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .expect("Time went backwards")
        .as_nanos();
    
    format!("user_data_{}_{}.json", timestamp, random_suffix)
}