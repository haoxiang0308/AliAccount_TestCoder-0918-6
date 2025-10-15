<?php
// PHP script to handle form processing
// This script processes form data and saves it to a file

// Function to generate a random filename
function generateRandomFilename($extension = 'txt') {
    $characters = '0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ';
    $randomString = '';
    for ($i = 0; $i < 10; $i++) {
        $randomString .= $characters[rand(0, strlen($characters) - 1)];
    }
    return $randomString . '.' . $extension;
}

// Check if form was submitted
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // Collect form data
    $name = isset($_POST['name']) ? htmlspecialchars($_POST['name']) : '';
    $email = isset($_POST['email']) ? htmlspecialchars($_POST['email']) : '';
    $message = isset($_POST['message']) ? htmlspecialchars($_POST['message']) : '';
    
    // Validate required fields
    $errors = [];
    if (empty($name)) {
        $errors[] = "Name is required";
    }
    if (empty($email)) {
        $errors[] = "Email is required";
    } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $errors[] = "Invalid email format";
    }
    
    if (empty($errors)) {
        // Prepare data to save
        $data = "Name: " . $name . "\n";
        $data .= "Email: " . $email . "\n";
        $data .= "Message: " . $message . "\n";
        $data .= "Submitted at: " . date('Y-m-d H:i:s') . "\n";
        $data .= "------------------------\n";
        
        // Generate random filename and save data
        $filename = generateRandomFilename('txt');
        $result = file_put_contents($filename, $data, FILE_APPEND | LOCK_EX);
        
        if ($result !== false) {
            echo "<h2>Form submitted successfully!</h2>";
            echo "<p>Data saved to file: <strong>" . $filename . "</strong></p>";
            echo "<p><a href='form.html'>Submit another form</a></p>";
        } else {
            echo "<h2>Error saving data!</h2>";
            echo "<p>Could not save form data to file.</p>";
        }
    } else {
        // Display errors
        echo "<h2>Errors in form submission:</h2>";
        echo "<ul>";
        foreach ($errors as $error) {
            echo "<li>" . $error . "</li>";
        }
        echo "</ul>";
        echo "<p><a href='form.html'>Go back to form</a></p>";
    }
} else {
    // If accessed directly without POST, show a message
    echo "<h2>Access denied!</h2>";
    echo "<p>Please submit the form.</p>";
    echo "<p><a href='form.html'>Go to form</a></p>";
}
?>