# Rust User Struct

Этот проект создает структуру Rust для пользователя с полями имя и возраст, и сохраняет экземпляр структуры в файл со случайным именем.

## Структура

```rust
#[derive(Serialize, Deserialize, Debug)]
struct User {
    name: String,
    age: u32,
}
```

## Зависимости

Для компиляции и запуска программы необходимы следующие зависимости, указанные в `Cargo.toml`:

```toml
[dependencies]
serde = { version = "1.0", features = ["derive"] }
serde_json = "1.0"
rand = "0.8"
```

## Компиляция и запуск

Для компиляции и запуска программы выполните следующие команды:

```bash
# Установка Rust (если еще не установлена)
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y

# Загрузка зависимостей и компиляция
cargo build

# Запуск программы
cargo run
```

Программа создаст JSON-файл со случайным именем в формате `user_data_<timestamp>_<random_suffix>.json`, содержащий сериализованные данные пользователя.