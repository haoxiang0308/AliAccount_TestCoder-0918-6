<?php
// MySQL Database Connection Script
$host = "localhost";
$user = "your_db_user";
$pass = "your_db_password";
$database = "your_database_name";

// Create connection using MySQLi
\$connection = new mysqli($host, $user, $pass, $database);

// Check connection
if ($connection->connect_error) {
    die("Connection failed: " . $connection->connect_error);
} 

echo "Connected successfully to MySQL database using MySQLi!";

// Alternative connection using PDO
try {
    $pdo = new PDO("mysql:host=$host;dbname=$database", $user, $pass);
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
    echo "\\nConnected successfully using PDO!";
} catch(PDOException $e) {
    echo "\\nConnection failed: " . $e->getMessage();
}

// Close connections
$connection->close();
$pdo = null;
?>
