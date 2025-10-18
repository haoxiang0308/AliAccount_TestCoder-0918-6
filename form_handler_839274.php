<?php
/**
 * PHP Script for Processing Form Data
 * This script handles form submissions, validates input, and saves data.
 */

// Set content type to HTML
header('Content-Type: text/html; charset=utf-8');

// Define the method for handling the request
$method = $_SERVER['REQUEST_METHOD'];

if ($method === 'POST') {
    // Process form data
    $formData = [];
    $errors = [];
    
    // Example form fields - modify these according to your form
    $expectedFields = ['name', 'email', 'message'];
    
    foreach ($expectedFields as $field) {
        if (isset($_POST[$field])) {
            $value = trim($_POST[$field]);
            
            // Basic validation
            switch ($field) {
                case 'name':
                    if (empty($value)) {
                        $errors[] = "Name is required.";
                    } elseif (strlen($value) < 2) {
                        $errors[] = "Name must be at least 2 characters long.";
                    }
                    break;
                    
                case 'email':
                    if (empty($value)) {
                        $errors[] = "Email is required.";
                    } elseif (!filter_var($value, FILTER_VALIDATE_EMAIL)) {
                        $errors[] = "Invalid email format.";
                    }
                    break;
                    
                case 'message':
                    if (empty($value)) {
                        $errors[] = "Message is required.";
                    } elseif (strlen($value) < 10) {
                        $errors[] = "Message must be at least 10 characters long.";
                    }
                    break;
            }
            
            $formData[$field] = htmlspecialchars($value, ENT_QUOTES, 'UTF-8');
        } else {
            $formData[$field] = '';
        }
    }
    
    // If no errors, save the data
    if (empty($errors)) {
        // Save to a file (you could also save to a database)
        $dataFile = 'form_submissions.txt';
        $timestamp = date('Y-m-d H:i:s');
        $entry = "[$timestamp] Name: {$formData['name']}, Email: {$formData['email']}, Message: {$formData['message']}\n";
        
        file_put_contents($dataFile, $entry, FILE_APPEND | LOCK_EX);
        
        // Success response
        echo "<!DOCTYPE html>
        <html lang='en'>
        <head>
            <meta charset='UTF-8'>
            <title>Form Submitted</title>
            <style>
                body { font-family: Arial, sans-serif; margin: 40px; background-color: #f5f5f5; }
                .container { max-width: 600px; margin: 0 auto; background: white; padding: 30px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
                .success { color: #2ecc71; font-weight: bold; }
            </style>
        </head>
        <body>
            <div class='container'>
                <h1>Form Submitted Successfully!</h1>
                <p class='success'>Thank you, {$formData['name']}, your message has been received.</p>
                <p><a href='".$_SERVER['PHP_SELF']."'>Submit another form</a></p>
            </div>
        </body>
        </html>";
    } else {
        // Show errors
        displayForm($errors, $formData);
    }
} else {
    // Show the form on GET request
    displayForm();
}

/**
 * Function to display the form
 * @param array $errors Array of error messages
 * @param array $formData Pre-filled form data
 */
function displayForm($errors = [], $formData = []) {
    $name = isset($formData['name']) ? $formData['name'] : '';
    $email = isset($formData['email']) ? $formData['email'] : '';
    $message = isset($formData['message']) ? $formData['message'] : '';
    
    echo "<!DOCTYPE html>
    <html lang='en'>
    <head>
        <meta charset='UTF-8'>
        <title>Contact Form</title>
        <style>
            body { font-family: Arial, sans-serif; margin: 40px; background-color: #f5f5f5; }
            .container { max-width: 600px; margin: 0 auto; background: white; padding: 30px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
            .form-group { margin-bottom: 20px; }
            label { display: block; margin-bottom: 5px; font-weight: bold; }
            input, textarea { width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 4px; box-sizing: border-box; }
            textarea { height: 120px; resize: vertical; }
            button { background-color: #3498db; color: white; padding: 12px 20px; border: none; border-radius: 4px; cursor: pointer; font-size: 16px; }
            button:hover { background-color: #2980b9; }
            .error { color: #e74c3c; margin-bottom: 15px; padding: 10px; background-color: #fadbd8; border-radius: 4px; }
        </style>
    </head>
    <body>
        <div class='container'>
            <h1>Contact Form</h1>";
            
    if (!empty($errors)) {
        echo "<div class='error'><strong>Please fix the following errors:</strong><br>";
        foreach ($errors as $error) {
            echo "- " . htmlspecialchars($error, ENT_QUOTES, 'UTF-8') . "<br>";
        }
        echo "</div>";
    }
    
    echo "
            <form method='post' action='".$_SERVER['PHP_SELF']."'>
                <div class='form-group'>
                    <label for='name'>Name *</label>
                    <input type='text' id='name' name='name' value='".htmlspecialchars($name, ENT_QUOTES, 'UTF-8')."' required>
                </div>
                
                <div class='form-group'>
                    <label for='email'>Email *</label>
                    <input type='email' id='email' name='email' value='".htmlspecialchars($email, ENT_QUOTES, 'UTF-8')."' required>
                </div>
                
                <div class='form-group'>
                    <label for='message'>Message *</label>
                    <textarea id='message' name='message' placeholder='Enter your message here...' required>".htmlspecialchars($message, ENT_QUOTES, 'UTF-8')."</textarea>
                </div>
                
                <button type='submit'>Submit Form</button>
            </form>
        </div>
    </body>
    </html>";
}
?>