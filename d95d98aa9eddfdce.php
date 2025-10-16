<?php
// Обработка формы
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Пример обработки данных формы
    $name = $_POST['name'] ?? '';
    $email = $_POST['email'] ?? '';
    
    // Простая валидация
    if (!empty($name) && !empty($email)) {
        // Здесь можно добавить логику сохранения в базу данных или файл
        $data = [
            'name' => $name,
            'email' => $email,
            'timestamp' => date('Y-m-d H:i:s')
        ];
        
        // Пример сохранения в файл
        $logFile = 'form_submissions.log';
        file_put_contents($logFile, json_encode($data) . PHP_EOL, FILE_APPEND | LOCK_EX);
        
        echo "Данные успешно сохранены!";
    } else {
        echo "Пожалуйста, заполните все обязательные поля.";
    }
} else {
    // Отображение формы
    ?>
    <!DOCTYPE html>
    <html>
    <head>
        <title>Форма</title>
    </head>
    <body>
        <form method="post" action="">
            <label for="name">Имя:</label>
            <input type="text" id="name" name="name" required><br><br>
            
            <label for="email">Email:</label>
            <input type="email" id="email" name="email" required><br><br>
            
            <input type="submit" value="Отправить">
        </form>
    </body>
    </html>
    <?php
}
?>