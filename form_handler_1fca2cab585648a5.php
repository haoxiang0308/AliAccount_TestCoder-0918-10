<?php
// Обработчик формы
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Проверяем, была ли отправлена форма
    if (isset($_POST['submit'])) {
        // Получаем и очищаем данные формы
        $name = isset($_POST['name']) ? htmlspecialchars($_POST['name']) : '';
        $email = isset($_POST['email']) ? htmlspecialchars($_POST['email']) : '';
        $message = isset($_POST['message']) ? htmlspecialchars($_POST['message']) : '';

        // Простая валидация
        $errors = [];
        if (empty($name)) {
            $errors[] = 'Имя обязательно для заполнения.';
        }
        if (empty($email)) {
            $errors[] = 'Email обязателен для заполнения.';
        } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
            $errors[] = 'Некорректный формат email.';
        }
        if (empty($message)) {
            $errors[] = 'Сообщение обязательно для заполнения.';
        }

        // Если нет ошибок, обрабатываем данные
        if (empty($errors)) {
            // В реальном приложении здесь будет сохранение в базу данных или отправка по email
            $response = [
                'status' => 'success',
                'message' => 'Форма успешно отправлена!',
                'data' => [
                    'name' => $name,
                    'email' => $email,
                    'message' => $message
                ]
            ];
            
            // Запись данных в лог-файл
            $log_entry = date('Y-m-d H:i:s') . " - Name: $name, Email: $email, Message: $message\n";
            file_put_contents('form_submissions.log', $log_entry, FILE_APPEND | LOCK_EX);
        } else {
            // Возвращаем ошибки
            $response = [
                'status' => 'error',
                'errors' => $errors
            ];
        }
        
        // Отправляем JSON-ответ
        header('Content-Type: application/json');
        echo json_encode($response);
        exit;
    }
}

// Если это GET-запрос, можно отобразить форму
?>
<!DOCTYPE html>
<html>
<head>
    <title>Форма обратной связи</title>
</head>
<body>
    <h2>Форма обратной связи</h2>
    <form method="post" action="">
        <div>
            <label for="name">Имя:</label><br>
            <input type="text" id="name" name="name" required><br>
        </div>
        <div>
            <label for="email">Email:</label><br>
            <input type="email" id="email" name="email" required><br>
        </div>
        <div>
            <label for="message">Сообщение:</label><br>
            <textarea id="message" name="message" rows="5" cols="40" required></textarea><br>
        </div>
        <div>
            <input type="submit" name="submit" value="Отправить">
        </div>
    </form>
</body>
</html>