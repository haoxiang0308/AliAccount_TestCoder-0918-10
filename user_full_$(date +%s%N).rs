// Определение структуры пользователя с полями имя и возраст
struct User {
    name: String,
    age: u32,
}

fn main() {
    // Создание экземпляра структуры
    let user = User {
        name: String::from("Анна"),
        age: 25,
    };

    // Генерация "случайного" имени файла на основе текущего времени
    use std::time::{SystemTime, UNIX_EPOCH};
    let random_num = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .expect("Время went backwards")
        .as_secs() as u32;
    
    let filename = format!("user_data_{}.txt", random_num);
    
    // Код для сохранения в файл (закомментирован, так как требует компиляции Rust)
    /*
    use std::fs::File;
    use std::io::Write;

    let mut file = File::create(&filename).expect("Не удалось создать файл");
    writeln!(file, "Имя: {}", user.name).expect("Не удалось записать имя");
    writeln!(file, "Возраст: {}", user.age).expect("Не удалось записать возраст");
    */
    
    println!("Структура User определена:");
    println!("  Имя: {}", user.name);
    println!("  Возраст: {}", user.age);
    println!("Данные были бы сохранены в файл: {}", filename);
}