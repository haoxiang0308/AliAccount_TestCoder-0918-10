<?php
// Обработка формы при отправке методом POST
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Пример обработки данных формы
    $name = isset($_POST['name']) ? htmlspecialchars($_POST['name']) : '';
    $email = isset($_POST['email']) ? htmlspecialchars($_POST['email']) : '';
    
    // Простой пример сохранения данных в файл
    $data = "Name: $name\nEmail: $email\n---\n";
    file_put_contents('form_data.txt', $data, FILE_APPEND | LOCK_EX);
    
    echo "Данные формы успешно обработаны и сохранены!";
} else {
    // Вывод простой формы для тестирования
    echo '
    <form method="post">
        <label for="name">Имя:</label><br>
        <input type="text" id="name" name="name"><br><br>
        
        <label for="email">Email:</label><br>
        <input type="email" id="email" name="email"><br><br>
        
        <input type="submit" value="Отправить">
    </form>
    ';
}
?>