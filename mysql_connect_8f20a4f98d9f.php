<?php
// MySQL Database Connection Script

// Database configuration
$servername = "localhost";
$username = "your_username";
$password = "your_password";
$dbname = "your_database";

// Method 1: Procedural approach
echo "Attempting connection using procedural approach...\n";

// Create connection
$conn = mysqli_connect($servername, $username, $password, $dbname);

// Check connection
if (!$conn) {
    die("Connection failed: " . mysqli_connect_error());
}
echo "Connected successfully using procedural approach\n";

// Close connection
mysqli_close($conn);

// Method 2: Object-oriented approach
echo "Attempting connection using object-oriented approach...\n";

try {
    $pdo = new PDO("mysql:host=$servername;dbname=$dbname", $username, $password);
    // Set the PDO error mode to exception
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
    echo "Connected successfully using PDO approach\n";
} catch(PDOException $e) {
    echo "Connection failed: " . $e->getMessage() . "\n";
}

// It's also possible to use MySQLi in object-oriented way
echo "Attempting connection using MySQLi object-oriented approach...\n";

$mysqli = new mysqli($servername, $username, $password, $dbname);

// Check connection
if ($mysqli->connect_error) {
    die("Connection failed: " . $mysqli->connect_error);
}
echo "Connected successfully using MySQLi object-oriented approach\n";

// Close connection
$mysqli->close();

echo "All connection attempts completed.\n";
?>
