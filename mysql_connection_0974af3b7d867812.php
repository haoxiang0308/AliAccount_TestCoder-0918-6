<?php
// MySQL Database Connection Script

// Database configuration
$host = 'localhost';        // Database host
$dbname = 'your_database';  // Database name
$username = 'your_username'; // Database username
$password = 'your_password'; // Database password
$port = 3306;              // Default MySQL port

try {
    // Create a new PDO instance
    $pdo = new PDO("mysql:host=$host;port=$port;dbname=$dbname", $username, $password);
    
    // Set the PDO error mode to exception
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
    
    // Success message
    echo "Connected successfully to MySQL database!\n";
    
    // Example: Perform a simple query
    $stmt = $pdo->query("SELECT VERSION()");
    $version = $stmt->fetch();
    echo "MySQL Version: " . $version[0] . "\n";
    
} catch(PDOException $e) {
    // Error handling
    echo "Connection failed: " . $e->getMessage() . "\n";
}

// Alternative MySQLi connection method (uncomment to use)
/*
$mysqli = new mysqli($host, $username, $password, $dbname, $port);

if ($mysqli->connect_error) {
    die('Connection failed: ' . $mysqli->connect_error);
}

echo "Connected successfully using MySQLi!\n";
$mysqli->close();
*/

// Close PDO connection
$pdo = null;
?>