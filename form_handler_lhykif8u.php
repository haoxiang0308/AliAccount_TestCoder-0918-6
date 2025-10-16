<?php
// Randomly named PHP script for form processing
// This script demonstrates form handling with data saved to a randomly named file

// Function to generate a random string for filename
function getRandomFileName($prefix = 'form_data', $extension = 'txt') {
    $characters = '0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ';
    $randomPart = '';
    for ($i = 0; $i < 12; $i++) {
        $randomPart .= $characters[rand(0, strlen($characters) - 1)];
    }
    return $prefix . '_' . $randomPart . '.' . $extension;
}

// Process form if submitted via POST
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Sanitize input data
    $formData = [
        'name' => isset($_POST['name']) ? trim(strip_tags($_POST['name'])) : '',
        'email' => isset($_POST['email']) ? trim(strip_tags($_POST['email'])) : '',
        'subject' => isset($_POST['subject']) ? trim(strip_tags($_POST['subject'])) : '',
        'message' => isset($_POST['message']) ? trim(strip_tags($_POST['message'])) : ''
    ];
    
    // Validation
    $errors = [];
    if (empty($formData['name'])) {
        $errors[] = 'Name is required';
    }
    
    if (empty($formData['email'])) {
        $errors[] = 'Email is required';
    } elseif (!filter_var($formData['email'], FILTER_VALIDATE_EMAIL)) {
        $errors[] = 'Invalid email format';
    }
    
    if (empty($formData['message'])) {
        $errors[] = 'Message is required';
    }
    
    // If no errors, save data
    if (empty($errors)) {
        // Create data string
        $data = "Form Submission\n";
        $data .= "==============\n";
        $data .= "Name: " . $formData['name'] . "\n";
        $data .= "Email: " . $formData['email'] . "\n";
        $data .= "Subject: " . $formData['subject'] . "\n";
        $data .= "Message: " . $formData['message'] . "\n";
        $data .= "Date: " . date('Y-m-d H:i:s') . "\n";
        $data .= "IP: " . $_SERVER['REMOTE_ADDR'] . "\n";
        $data .= "================\n\n";
        
        // Generate random filename
        $randomFileName = getRandomFileName();
        
        // Save to file
        if (file_put_contents($randomFileName, $data, LOCK_EX)) {
            echo "<h2>Success!</h2>";
            echo "<p>Form submitted successfully.</p>";
            echo "<p>Data saved to: <strong>{$randomFileName}</strong></p>";
        } else {
            echo "<h2>Error</h2>";
            echo "<p>Could not save form data.</p>";
        }
    } else {
        // Show errors
        echo "<h2>Form Errors:</h2>";
        echo "<ul>";
        foreach ($errors as $error) {
            echo "<li>{$error}</li>";
        }
        echo "</ul>";
        echo "<a href='javascript:history.back()'>Go back and fix errors</a>";
    }
} else {
    // Display form if accessed directly
    ?>
    <!DOCTYPE html>
    <html>
    <head>
        <title>Form Processing Example</title>
        <style>
            body { font-family: Arial, sans-serif; margin: 40px; background-color: #f5f5f5; }
            .form-container { max-width: 600px; margin: 0 auto; background: white; padding: 20px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
            .form-group { margin-bottom: 15px; }
            label { display: block; margin-bottom: 5px; font-weight: bold; }
            input, textarea { width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 4px; box-sizing: border-box; }
            textarea { height: 120px; }
            button { background-color: #4CAF50; color: white; padding: 12px 20px; border: none; border-radius: 4px; cursor: pointer; font-size: 16px; }
            button:hover { background-color: #45a049; }
            h1 { text-align: center; color: #333; }
        </style>
    </head>
    <body>
        <div class="form-container">
            <h1>Contact Form</h1>
            <form method="post" action="">
                <div class="form-group">
                    <label for="name">Name *</label>
                    <input type="text" id="name" name="name" required>
                </div>
                
                <div class="form-group">
                    <label for="email">Email *</label>
                    <input type="email" id="email" name="email" required>
                </div>
                
                <div class="form-group">
                    <label for="subject">Subject</label>
                    <input type="text" id="subject" name="subject">
                </div>
                
                <div class="form-group">
                    <label for="message">Message *</label>
                    <textarea id="message" name="message" placeholder="Enter your message here..." required></textarea>
                </div>
                
                <button type="submit">Submit Form</button>
            </form>
        </div>
    </body>
    </html>
    <?php
}
?>