<?php
/**
 * MySQL Database Connection Script
 * This script demonstrates how to connect to a MySQL database using PHP
 */

// Database configuration
$host = 'localhost';        // Database host
$dbname = 'your_database';  // Database name
$username = 'your_username'; // Database username
$password = 'your_password'; // Database password
$port = 3306;              // MySQL default port (optional)

try {
    // Create a new PDO instance
    $dsn = "mysql:host=$host;dbname=$dbname;charset=utf8mb4";
    
    // For connections with specific port
    // $dsn = "mysql:host=$host;port=$port;dbname=$dbname;charset=utf8mb4";
    
    $pdo = new PDO($dsn, $username, $password, [
        PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
        PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
        PDO::ATTR_EMULATE_PREPARES => false,
    ]);
    
    echo "Connected successfully to the database!\n";
    
    // Example: Test the connection by fetching server info
    $stmt = $pdo->query("SELECT VERSION() as version");
    $version = $stmt->fetch();
    echo "MySQL Version: " . $version['version'] . "\n";
    
} catch (PDOException $e) {
    // Handle connection errors
    echo "Connection failed: " . $e->getMessage() . "\n";
    exit(1);
}

// Function to close the connection when done
function closeConnection(&$pdo) {
    $pdo = null;
    echo "Database connection closed.\n";
}

// Example usage of the connection
// Uncomment the lines below when you want to close the connection
// closeConnection($pdo);

?>