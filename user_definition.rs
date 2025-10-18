// Определение структуры пользователя с полями имя и возраст
struct User {
    name: String,
    age: u32,
}

// Функция для демонстрации создания и сохранения пользователя
// (в реальном приложении потребуется использовать std::fs для записи в файл)
fn demonstrate_user_creation() {
    // Создание экземпляра структуры
    let user = User {
        name: String::from("Алексей"),
        age: 30,
    };

    // Генерация "случайного" имени файла на основе текущего времени
    use std::time::{SystemTime, UNIX_EPOCH};
    let random_num = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .expect("Время went backwards")
        .as_secs() as u32;
    
    let filename = format!("user_data_{}.txt", random_num);
    
    println!("Структура User создана:");
    println!("  Имя: {}", user.name);
    println!("  Возраст: {}", user.age);
    println!("Данные будут сохранены в файл: {}", filename);
    
    // В комментариях показано, как можно сохранить данные в файл
    /*
    use std::fs::File;
    use std::io::Write;

    let mut file = File::create(&filename).expect("Не удалось создать файл");
    writeln!(file, "Имя: {}", user.name).expect("Не удалось записать имя");
    writeln!(file, "Возраст: {}", user.age).expect("Не удалось записать возраст");
    */
}

fn main() {
    demonstrate_user_creation();
}