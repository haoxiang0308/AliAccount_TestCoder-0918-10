// Определение структуры пользователя с полями имя и возраст
struct User {
    name: String,
    age: u32,
}

fn main() {
    // Создание экземпляра структуры
    let user = User {
        name: String::from("Алексей"),
        age: 30,
    };

    // Сохранение данных в файл
    use std::fs::File;
    use std::io::Write;

    // Генерация случайного имени файла на основе текущего времени
    let filename = format!("user_data_{}.txt", get_random_u32());
    
    let mut file = File::create(&filename).expect("Не удалось создать файл");
    writeln!(file, "Имя: {}", user.name).expect("Не удалось записать имя");
    writeln!(file, "Возраст: {}", user.age).expect("Не удалось записать возраст");
    
    println!("Данные пользователя сохранены в файл: {}", filename);
}

use std::time::{SystemTime, UNIX_EPOCH};

// Функция для генерации "случайного" числа на основе времени
fn get_random_u32() -> u32 {
    SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .expect("Время went backwards")
        .as_secs() as u32
}