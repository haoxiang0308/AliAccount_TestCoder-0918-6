<?php
/**
 * Script to copy the form handler to a file with a random name
 */
 
// Function to generate a random filename
function generateRandomFileName($extension = 'php') {
    $characters = '0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ';
    $randomString = '';
    for ($i = 0; $i < 10; $i++) {
        $randomString .= $characters[rand(0, strlen($characters) - 1)];
    }
    return $randomString . '.' . $extension;
}

// Source file
$sourceFile = __DIR__ . '/form_handler.php';

// Check if source file exists
if (!file_exists($sourceFile)) {
    die("Source file does not exist: " . $sourceFile . "\n");
}

// Generate a random filename
$randomFileName = generateRandomFileName('php');
$destinationFile = __DIR__ . '/' . $randomFileName;

// Copy the file
$result = copy($sourceFile, $destinationFile);

if ($result) {
    echo "Form handler script copied successfully to: " . $randomFileName . "\n";
    echo "Full path: " . $destinationFile . "\n";
} else {
    echo "Error copying file.\n";
}
?>