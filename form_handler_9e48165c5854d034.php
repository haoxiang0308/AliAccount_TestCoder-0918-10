<?php
// PHP script to handle form processing
// This script processes form data and saves it appropriately

// Set content type to HTML
header('Content-Type: text/html; charset=utf-8');

// Function to sanitize input data
function sanitizeInput($data) {
    $data = trim($data);
    $data = stripslashes($data);
    $data = htmlspecialchars($data);
    return $data;
}

// Check if the request method is POST
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // Process form data
    $name = isset($_POST['name']) ? sanitizeInput($_POST['name']) : '';
    $email = isset($_POST['email']) ? sanitizeInput($_POST['email']) : '';
    $message = isset($_POST['message']) ? sanitizeInput($_POST['message']) : '';
    
    // Validate required fields
    $errors = array();
    
    if (empty($name)) {
        $errors[] = "Name is required";
    }
    
    if (empty($email)) {
        $errors[] = "Email is required";
    } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $errors[] = "Invalid email format";
    }
    
    if (empty($message)) {
        $errors[] = "Message is required";
    }
    
    // If no errors, save the data
    if (empty($errors)) {
        // Create a data string to save
        $data = "Name: " . $name . "\n";
        $data .= "Email: " . $email . "\n";
        $data .= "Message: " . $message . "\n";
        $data .= "Date: " . date('Y-m-d H:i:s') . "\n";
        $data .= "-------------------------\n";
        
        // Save to a file
        $filename = "form_submissions.txt";
        file_put_contents($filename, $data, FILE_APPEND | LOCK_EX);
        
        // Success response
        echo "<!DOCTYPE html>
        <html lang='en'>
        <head>
            <meta charset='UTF-8'>
            <meta name='viewport' content='width=device-width, initial-scale=1.0'>
            <title>Form Submission Result</title>
            <style>
                body { font-family: Arial, sans-serif; margin: 40px; background-color: #f5f5f5; }
                .container { max-width: 600px; margin: 0 auto; background: white; padding: 30px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
                .success { color: green; }
            </style>
        </head>
        <body>
            <div class='container'>
                <h2 class='success'>Form Submitted Successfully!</h2>
                <p>Thank you, <strong>" . $name . "</strong>, for your message. We'll get back to you soon.</p>
                <p><a href='javascript:history.back()'>Go back</a></p>
            </div>
        </body>
        </html>";
    } else {
        // Display errors
        echo "<!DOCTYPE html>
        <html lang='en'>
        <head>
            <meta charset='UTF-8'>
            <meta name='viewport' content='width=device-width, initial-scale=1.0'>
            <title>Form Errors</title>
            <style>
                body { font-family: Arial, sans-serif; margin: 40px; background-color: #f5f5f5; }
                .container { max-width: 600px; margin: 0 auto; background: white; padding: 30px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
                .error { color: red; }
            </style>
        </head>
        <body>
            <div class='container'>
                <h2 class='error'>Form Errors:</h2>
                <ul>";
        foreach ($errors as $error) {
            echo "<li>" . $error . "</li>";
        }
        echo "    </ul>
                <p><a href='javascript:history.back()'>Go back to fix errors</a></p>
            </div>
        </body>
        </html>";
    }
} else {
    // If not a POST request, show the form
    echo "<!DOCTYPE html>
    <html lang='en'>
    <head>
        <meta charset='UTF-8'>
        <meta name='viewport' content='width=device-width, initial-scale=1.0'>
        <title>Contact Form</title>
        <style>
            body { font-family: Arial, sans-serif; margin: 40px; background-color: #f5f5f5; }
            .container { max-width: 600px; margin: 0 auto; background: white; padding: 30px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
            .form-group { margin-bottom: 20px; }
            label { display: block; margin-bottom: 5px; font-weight: bold; }
            input[type='text'], input[type='email'], textarea { width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 4px; box-sizing: border-box; }
            textarea { height: 120px; resize: vertical; }
            input[type='submit'] { background-color: #4CAF50; color: white; padding: 12px 20px; border: none; border-radius: 4px; cursor: pointer; font-size: 16px; }
            input[type='submit']:hover { background-color: #45a049; }
        </style>
    </head>
    <body>
        <div class='container'>
            <h1>Contact Form</h1>
            <form method='post' action='" . htmlspecialchars($_SERVER["PHP_SELF"]) . "'>
                <div class='form-group'>
                    <label for='name'>Name *</label>
                    <input type='text' id='name' name='name' required>
                </div>
                
                <div class='form-group'>
                    <label for='email'>Email *</label>
                    <input type='email' id='email' name='email' required>
                </div>
                
                <div class='form-group'>
                    <label for='message'>Message *</label>
                    <textarea id='message' name='message' placeholder='Enter your message here...' required></textarea>
                </div>
                
                <input type='submit' value='Submit'>
            </form>
        </div>
    </body>
    </html>";
}
?>