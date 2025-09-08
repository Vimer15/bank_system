
<?php
// bacand/connect_bd.php
$host = "localhost";
$user = "root"; 
$password = "";
$database = "vaybank"; // Измени на название твоей БД

// Подключение
$conn = mysqli_connect($host, $user, $password, $database);

// Проверка подключения
if (!$conn) {
    die("Ошибка подключения к базе данных: " . mysqli_connect_error());
}

// Устанавливаем кодировку
mysqli_set_charset($conn, "utf8");
?>