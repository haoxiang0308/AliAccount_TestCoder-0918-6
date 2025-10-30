<?php
// Form processing script
// This script handles form submissions and processes the data

// Set content type to HTML
header('Content-Type: text/html; charset=utf-8');

// Function to sanitize input data
function sanitizeInput($data) {
    $data = trim($data);
    $data = stripslashes($data);
    $data = htmlspecialchars($data);
    return $data;
}

// Check if form was submitted using POST method
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // Process form data
    $name = isset($_POST["name"]) ? sanitizeInput($_POST["name"]) : '';
    $email = isset($_POST["email"]) ? sanitizeInput($_POST["email"]) : '';
    $message = isset($_POST["message"]) ? sanitizeInput($_POST["message"]) : '';
    
    // Validation
    $errors = array();
    
    if (empty($name)) {
        $errors[] = "Name is required";
    }
    
    if (empty($email)) {
        $errors[] = "Email is required";
    } else if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $errors[] = "Invalid email format";
    }
    
    if (empty($message)) {
        $errors[] = "Message is required";
    }
    
    // If no errors, save data
    if (empty($errors)) {
        // Prepare data for saving
        $formData = array(
            'name' => $name,
            'email' => $email,
            'message' => $message,
            'timestamp' => date('Y-m-d H:i:s')
        );
        
        // Convert to JSON string
        $jsonString = json_encode($formData, JSON_PRETTY_PRINT);
        
        // Save to file
        $filename = "form_submissions_" . date('Y-m-d') . ".json";
        $existingData = array();
        
        // Read existing data if file exists
        if (file_exists($filename)) {
            $existingData = json_decode(file_get_contents($filename), true);
            if (!$existingData) {
                $existingData = array();
            }
        }
        
        // Add new data
        $existingData[] = $formData;
        
        // Write to file
        if (file_put_contents($filename, json_encode($existingData, JSON_PRETTY_PRINT))) {
            echo "<h2>Form Submitted Successfully!</h2>";
            echo "<p>Thank you for your submission, " . $name . ".</p>";
            echo "<p>We will contact you at " . $email . ".</p>";
        } else {
            echo "<h2>Error saving form data!</h2>";
            echo "<p>Please try again later.</p>";
        }
    } else {
        // Display errors
        echo "<h2>There were errors in your submission:</h2>";
        echo "<ul>";
        foreach ($errors as $error) {
            echo "<li>" . $error . "</li>";
        }
        echo "</ul>";
        echo '<a href="#" onclick="window.history.back();">Go back and fix errors</a>';
    }
} else {
    // Display the form if accessed directly
    echo '
    <!DOCTYPE html>
    <html>
    <head>
        <title>Sample Form</title>
        <style>
            body { font-family: Arial, sans-serif; max-width: 600px; margin: 50px auto; padding: 20px; }
            .form-group { margin-bottom: 15px; }
            label { display: block; margin-bottom: 5px; font-weight: bold; }
            input, textarea { width: 100%; padding: 8px; border: 1px solid #ccc; border-radius: 4px; }
            button { background-color: #4CAF50; color: white; padding: 10px 20px; border: none; border-radius: 4px; cursor: pointer; }
            button:hover { background-color: #45a049; }
        </style>
    </head>
    <body>
        <h1>Contact Form</h1>
        <form method="post" action="">
            <div class="form-group">
                <label for="name">Name:</label>
                <input type="text" id="name" name="name" required>
            </div>
            <div class="form-group">
                <label for="email">Email:</label>
                <input type="email" id="email" name="email" required>
            </div>
            <div class="form-group">
                <label for="message">Message:</label>
                <textarea id="message" name="message" rows="5" required></textarea>
            </div>
            <button type="submit">Submit</button>
        </form>
    </body>
    </html>';
}
?>