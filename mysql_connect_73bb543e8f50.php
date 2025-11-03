<?php
/**
 * MySQL Database Connection Script
 * This script demonstrates how to connect to a MySQL database using PHP
 */

// Database configuration
$servername = "localhost";
$username = "your_username";
$password = "your_password";
$dbname = "your_database";

// Method 1: Using MySQLi (Object-Oriented)
echo "Attempting connection using MySQLi (OOP)...\n";
$mysqli = new mysqli($servername, $username, $password, $dbname);

// Check connection
if ($mysqli->connect_error) {
    die("Connection failed: " . $mysqli->connect_error);
}
echo "Connected successfully using MySQLi (OOP)\n";

// Close connection
$mysqli->close();

// Method 2: Using MySQLi (Procedural)
echo "Attempting connection using MySQLi (Procedural)...\n";
$connection = mysqli_connect($servername, $username, $password, $dbname);

// Check connection
if (!$connection) {
    die("Connection failed: " . mysqli_connect_error());
}
echo "Connected successfully using MySQLi (Procedural)\n";

// Close connection
mysqli_close($connection);

// Method 3: Using PDO
echo "Attempting connection using PDO...\n";
try {
    $pdo = new PDO("mysql:host=$servername;dbname=$dbname", $username, $password);
    // Set the PDO error mode to exception
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
    echo "Connected successfully using PDO\n";
} catch(PDOException $e) {
    die("Connection failed: " . $e->getMessage());
}

// Close connection
$pdo = null;

echo "All connection methods tested successfully!\n";
?>