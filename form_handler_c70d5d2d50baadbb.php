<?php
// Form Processing Script
// Generated with random filename: form_handler_c70d5d2d50baadbb.php

// Set content type to HTML
header('Content-Type: text/html; charset=utf-8');

// Define allowed fields
$allowed_fields = ['name', 'email', 'message', 'subject'];

// Initialize response array
$response = [
    'success' => false,
    'errors' => [],
    'data' => []
];

// Check if form was submitted
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Process each allowed field
    foreach ($allowed_fields as $field) {
        if (isset($_POST[$field])) {
            $value = trim($_POST[$field]);
            
            // Validate and sanitize input
            switch ($field) {
                case 'name':
                    if (empty($value)) {
                        $response['errors'][] = 'Name is required';
                    } else {
                        $response['data'][$field] = htmlspecialchars($value, ENT_QUOTES, 'UTF-8');
                    }
                    break;
                    
                case 'email':
                    if (empty($value)) {
                        $response['errors'][] = 'Email is required';
                    } elseif (!filter_var($value, FILTER_VALIDATE_EMAIL)) {
                        $response['errors'][] = 'Invalid email format';
                    } else {
                        $response['data'][$field] = htmlspecialchars($value, ENT_QUOTES, 'UTF-8');
                    }
                    break;
                    
                case 'subject':
                    if (!empty($value)) {
                        $response['data'][$field] = htmlspecialchars($value, ENT_QUOTES, 'UTF-8');
                    }
                    break;
                    
                case 'message':
                    if (empty($value)) {
                        $response['errors'][] = 'Message is required';
                    } else {
                        $response['data'][$field] = htmlspecialchars($value, ENT_QUOTES, 'UTF-8');
                    }
                    break;
            }
        }
    }
    
    // If no errors, mark as successful
    if (empty($response['errors'])) {
        $response['success'] = true;
        
        // Optional: Save to file or database
        // Here we'll save to a simple text file
        $log_entry = date('Y-m-d H:i:s') . " - Form submission:\n";
        foreach ($response['data'] as $key => $value) {
            $log_entry .= "$key: $value\n";
        }
        $log_entry .= "---\n";
        
        file_put_contents('form_submissions.log', $log_entry, FILE_APPEND | LOCK_EX);
    }
}

// Output response
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    if ($response['success']) {
        echo "<!DOCTYPE html>
        <html lang='en'>
        <head>
            <meta charset='UTF-8'>
            <title>Form Submitted</title>
            <style>
                body { font-family: Arial, sans-serif; margin: 40px; background-color: #f5f5f5; }
                .success { background-color: #dff0d8; color: #3c763d; padding: 15px; border-radius: 5px; border: 1px solid #d6e9c6; }
            </style>
        </head>
        <body>
            <div class='success'>
                <h2>Form Submitted Successfully!</h2>
                <p>Thank you for your submission. Here's what you sent:</p>
                <ul>";
        foreach ($response['data'] as $key => $value) {
            echo "<li><strong>" . ucfirst($key) . ":</strong> " . $value . "</li>";
        }
        echo "</ul>
                <a href=''>Submit another form</a>
            </div>
        </body>
        </html>";
    } else {
        echo "<!DOCTYPE html>
        <html lang='en'>
        <head>
            <meta charset='UTF-8'>
            <title>Form Errors</title>
            <style>
                body { font-family: Arial, sans-serif; margin: 40px; background-color: #f5f5f5; }
                .error { background-color: #f2dede; color: #a94442; padding: 15px; border-radius: 5px; border: 1px solid #ebccd1; }
            </style>
        </head>
        <body>
            <div class='error'>
                <h2>Please fix the following errors:</h2>
                <ul>";
        foreach ($response['errors'] as $error) {
            echo "<li>$error</li>";
        }
        echo "</ul>
                <a href='javascript:history.back()'>Go back and try again</a>
            </div>
        </body>
        </html>";
    }
} else {
    // Display the form if not submitted
    echo "<!DOCTYPE html>
    <html lang='en'>
    <head>
        <meta charset='UTF-8'>
        <title>Contact Form</title>
        <style>
            body { font-family: Arial, sans-serif; margin: 40px; background-color: #f5f5f5; }
            .form-container { max-width: 500px; margin: 0 auto; background: white; padding: 20px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
            .form-group { margin-bottom: 15px; }
            label { display: block; margin-bottom: 5px; font-weight: bold; }
            input, textarea { width: 100%; padding: 8px; border: 1px solid #ddd; border-radius: 4px; box-sizing: border-box; }
            textarea { height: 100px; }
            .submit-btn { background-color: #4CAF50; color: white; padding: 10px 15px; border: none; border-radius: 4px; cursor: pointer; }
            .submit-btn:hover { background-color: #45a049; }
        </style>
    </head>
    <body>
        <div class='form-container'>
            <h2>Contact Form</h2>
            <form method='POST' action=''>
                <div class='form-group'>
                    <label for='name'>Name *</label>
                    <input type='text' id='name' name='name' required>
                </div>
                
                <div class='form-group'>
                    <label for='email'>Email *</label>
                    <input type='email' id='email' name='email' required>
                </div>
                
                <div class='form-group'>
                    <label for='subject'>Subject</label>
                    <input type='text' id='subject' name='subject'>
                </div>
                
                <div class='form-group'>
                    <label for='message'>Message *</label>
                    <textarea id='message' name='message' required></textarea>
                </div>
                
                <button type='submit' class='submit-btn'>Submit</button>
            </form>
        </div>
    </body>
    </html>";
}
?>