<?php
/**
 * Form Processing Script
 * Handles form submission, validates input, and processes data
 */

// Set content type
header('Content-Type: text/html; charset=utf-8');

// Define allowed methods
$allowed_methods = ['GET', 'POST'];
if (!in_array($_SERVER['REQUEST_METHOD'], $allowed_methods)) {
    http_response_code(405);
    die('Method not allowed');
}

// Initialize variables
$errors = [];
$success = false;
$form_data = [];

/**
 * Sanitize input data
 */
function sanitize_input($data) {
    $data = trim($data);
    $data = stripslashes($data);
    $data = htmlspecialchars($data);
    return $data;
}

/**
 * Validate email format
 */
function validate_email($email) {
    return filter_var($email, FILTER_VALIDATE_EMAIL);
}

/**
 * Validate required field
 */
function validate_required($value) {
    return !empty(trim($value));
}

// Process form if submitted via POST
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Process form fields
    if (isset($_POST['name'])) {
        $name = sanitize_input($_POST['name']);
        if (!validate_required($name)) {
            $errors['name'] = 'Name is required';
        } else {
            $form_data['name'] = $name;
        }
    }

    if (isset($_POST['email'])) {
        $email = sanitize_input($_POST['email']);
        if (!validate_required($email)) {
            $errors['email'] = 'Email is required';
        } elseif (!validate_email($email)) {
            $errors['email'] = 'Email format is invalid';
        } else {
            $form_data['email'] = $email;
        }
    }

    if (isset($_POST['message'])) {
        $message = sanitize_input($_POST['message']);
        if (!validate_required($message)) {
            $errors['message'] = 'Message is required';
        } else {
            $form_data['message'] = $message;
        }
    }

    // If no errors, process the form
    if (empty($errors)) {
        // Here you would typically save to database, send email, etc.
        // For this example, we'll just mark success
        
        // Example: Log form submission (in a real app, use proper logging)
        $log_entry = date('Y-m-d H:i:s') . " - Form submitted by {$form_data['name']} ({$form_data['email']}): {$form_data['message']}\n";
        file_put_contents('form_submissions.log', $log_entry, FILE_APPEND | LOCK_EX);
        
        $success = true;
    }
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Form Handler</title>
    <style>
        body { font-family: Arial, sans-serif; max-width: 600px; margin: 50px auto; padding: 20px; }
        .form-group { margin-bottom: 15px; }
        label { display: block; margin-bottom: 5px; font-weight: bold; }
        input, textarea { width: 100%; padding: 8px; border: 1px solid #ccc; border-radius: 4px; }
        textarea { height: 100px; }
        .btn { background-color: #4CAF50; color: white; padding: 10px 15px; border: none; border-radius: 4px; cursor: pointer; }
        .btn:hover { background-color: #45a049; }
        .error { color: red; font-size: 0.9em; }
        .success { background-color: #dff0d8; color: #3c763d; padding: 10px; border-radius: 4px; margin-bottom: 15px; }
    </style>
</head>
<body>
    <h1>Contact Form</h1>
    
    <?php if ($success): ?>
        <div class="success">
            <p>Thank you, <?php echo $form_data['name']; ?>! Your message has been received.</p>
        </div>
    <?php endif; ?>
    
    <form method="post" action="">
        <div class="form-group">
            <label for="name">Name:</label>
            <input type="text" id="name" name="name" value="<?php echo isset($form_data['name']) ? $form_data['name'] : ''; ?>">
            <?php if (isset($errors['name'])): ?>
                <div class="error"><?php echo $errors['name']; ?></div>
            <?php endif; ?>
        </div>
        
        <div class="form-group">
            <label for="email">Email:</label>
            <input type="email" id="email" name="email" value="<?php echo isset($form_data['email']) ? $form_data['email'] : ''; ?>">
            <?php if (isset($errors['email'])): ?>
                <div class="error"><?php echo $errors['email']; ?></div>
            <?php endif; ?>
        </div>
        
        <div class="form-group">
            <label for="message">Message:</label>
            <textarea id="message" name="message"><?php echo isset($form_data['message']) ? $form_data['message'] : ''; ?></textarea>
            <?php if (isset($errors['message'])): ?>
                <div class="error"><?php echo $errors['message']; ?></div>
            <?php endif; ?>
        </div>
        
        <button type="submit" class="btn">Submit</button>
    </form>
</body>
</html>