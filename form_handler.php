<?php
/**
 * PHP script to handle form processing
 * This script demonstrates how to process form data and save it
 */

// Function to generate a random filename
function generateRandomFilename($extension = 'php') {
    $characters = '0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ';
    $randomString = '';
    for ($i = 0; $i < 10; $i++) {
        $randomString .= $characters[rand(0, strlen($characters) - 1)];
    }
    return $randomString . '.' . $extension;
}

// Generate a random filename
$randomFilename = generateRandomFilename('php');

// Process form data if form was submitted
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Sanitize and validate form data
    $formData = [];
    
    foreach ($_POST as $key => $value) {
        // Sanitize input data
        $formData[$key] = htmlspecialchars(strip_tags(trim($value)));
    }
    
    // Example: Save form data to a file
    $dataToSave = "Form Submission Data:\n";
    $dataToSave .= date('Y-m-d H:i:s') . "\n";
    
    foreach ($formData as $key => $value) {
        $dataToSave .= "$key: $value\n";
    }
    
    $dataToSave .= "---\n\n";
    
    // Save to a log file
    file_put_contents('form_submissions.txt', $dataToSave, FILE_APPEND | LOCK_EX);
    
    // Prepare success message
    $message = "Form processed successfully! Data saved with random filename: $randomFilename";
} else {
    // Display a simple form for testing
    ?>
    <!DOCTYPE html>
    <html>
    <head>
        <title>Form Processing Example</title>
    </head>
    <body>
        <h2>Sample Form</h2>
        <form method="POST" action="">
            <p>
                <label for="name">Name:</label><br>
                <input type="text" id="name" name="name" required>
            </p>
            <p>
                <label for="email">Email:</label><br>
                <input type="email" id="email" name="email" required>
            </p>
            <p>
                <label for="message">Message:</label><br>
                <textarea id="message" name="message"></textarea>
            </p>
            <p>
                <input type="submit" value="Submit">
            </p>
        </form>
    </body>
    </html>
    <?php
    exit;
}
?>

<!DOCTYPE html>
<html>
<head>
    <title>Form Processed</title>
</head>
<body>
    <h2>Form Processed Successfully</h2>
    <p><?php echo $message; ?></p>
    <p>Form data has been sanitized and saved.</p>
</body>
</html>