<?php
/**
 * Form Processing Script
 * Handles form submission, validates input, and saves data
 */

// Set content type
header('Content-Type: text/html; charset=utf-8');

// Define the form fields we expect
$expected_fields = ['name', 'email', 'message'];

// Function to sanitize input
function sanitize_input($data) {
    $data = trim($data);
    $data = stripslashes($data);
    $data = htmlspecialchars($data);
    return $data;
}

// Function to validate email
function validate_email($email) {
    return filter_var($email, FILTER_VALIDATE_EMAIL);
}

// Check if form was submitted
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $form_data = array();
    $errors = array();
    
    // Process each expected field
    foreach ($expected_fields as $field) {
        if (isset($_POST[$field])) {
            $value = sanitize_input($_POST[$field]);
            
            // Special validation for email
            if ($field === 'email' && !empty($value) && !validate_email($value)) {
                $errors[] = "Invalid email format for field: $field";
            } else {
                $form_data[$field] = $value;
            }
        } else {
            // Check if required field is missing
            if ($field === 'name' || $field === 'email') { // Making name and email required as examples
                $errors[] = "Required field missing: $field";
            } else {
                $form_data[$field] = ''; // Optional field, set to empty
            }
        }
    }
    
    // If no errors, save the data
    if (empty($errors)) {
        // Save to a file (in a real application, you might save to a database)
        $filename = 'form_submissions_' . date('Y-m-d') . '.txt';
        $log_entry = date('Y-m-d H:i:s') . " - " . 
                    "Name: " . $form_data['name'] . ", " .
                    "Email: " . $form_data['email'] . ", " .
                    "Message: " . substr($form_data['message'], 0, 100) . "\n";
        
        file_put_contents($filename, $log_entry, FILE_APPEND | LOCK_EX);
        
        // Success response
        echo "<!DOCTYPE html>
        <html>
        <head>
            <title>Form Submission Result</title>
            <style>
                body { font-family: Arial, sans-serif; margin: 40px; background-color: #f5f5f5; }
                .success { background-color: #d4edda; color: #155724; padding: 15px; border-radius: 5px; border: 1px solid #c3e6cb; }
            </style>
        </head>
        <body>
            <div class='success'>
                <h2>Form Submitted Successfully!</h2>
                <p>Thank you for your submission, " . htmlspecialchars($form_data['name']) . ".</p>
                <p>We will contact you at " . htmlspecialchars($form_data['email']) . " if needed.</p>
                <p><a href='".$_SERVER['PHP_SELF']."'>Submit another form</a></p>
            </div>
        </body>
        </html>";
    } else {
        // Show errors
        echo "<!DOCTYPE html>
        <html>
        <head>
            <title>Form Errors</title>
            <style>
                body { font-family: Arial, sans-serif; margin: 40px; background-color: #f5f5f5; }
                .error { background-color: #f8d7da; color: #721c24; padding: 15px; border-radius: 5px; border: 1px solid #f5c6cb; margin-bottom: 15px; }
            </style>
        </head>
        <body>";
        
        foreach ($errors as $error) {
            echo "<div class='error'>Error: " . htmlspecialchars($error) . "</div>";
        }
        
        echo "<p><a href='".$_SERVER['PHP_SELF']."'>Go back to form</a></p>
        </body>
        </html>";
    }
} else {
    // Display the form if not submitted
    echo "<!DOCTYPE html>
    <html>
    <head>
        <title>Contact Form</title>
        <style>
            body { font-family: Arial, sans-serif; margin: 40px; background-color: #f5f5f5; }
            .form-container { max-width: 500px; margin: 0 auto; background: white; padding: 20px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
            .form-group { margin-bottom: 15px; }
            label { display: block; margin-bottom: 5px; font-weight: bold; }
            input[type='text'], input[type='email'], textarea { width: 100%; padding: 8px; border: 1px solid #ccc; border-radius: 4px; box-sizing: border-box; }
            textarea { height: 100px; resize: vertical; }
            input[type='submit'] { background-color: #007cba; color: white; padding: 10px 20px; border: none; border-radius: 4px; cursor: pointer; }
            input[type='submit']:hover { background-color: #005a87; }
        </style>
    </head>
    <body>
        <div class='form-container'>
            <h2>Contact Form</h2>
            <form method='post' action='" . $_SERVER['PHP_SELF'] . "'>
                <div class='form-group'>
                    <label for='name'>Name *</label>
                    <input type='text' id='name' name='name' required>
                </div>
                
                <div class='form-group'>
                    <label for='email'>Email *</label>
                    <input type='email' id='email' name='email' required>
                </div>
                
                <div class='form-group'>
                    <label for='message'>Message</label>
                    <textarea id='message' name='message' placeholder='Enter your message here'></textarea>
                </div>
                
                <input type='submit' value='Submit'>
            </form>
        </div>
    </body>
    </html>";
}
?>