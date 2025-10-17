<?php
/**
 * Form Processing Script
 * Handles form submission with validation and sanitization
 */

// Set content type to HTML
header('Content-Type: text/html; charset=utf-8');

// Function to sanitize input data
function sanitizeInput($data) {
    $data = trim($data);
    $data = stripslashes($data);
    $data = htmlspecialchars($data);
    return $data;
}

// Check if form was submitted
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // Initialize variables
    $name = $email = $message = "";
    $nameErr = $emailErr = $messageErr = "";
    $hasError = false;
    
    // Process Name field
    if (empty($_POST["name"])) {
        $nameErr = "Name is required";
        $hasError = true;
    } else {
        $name = sanitizeInput($_POST["name"]);
        // Validate name (only letters and whitespace allowed)
        if (!preg_match("/^[a-zA-Z-' ]*$/", $name)) {
            $nameErr = "Only letters and white space allowed";
            $hasError = true;
        }
    }
    
    // Process Email field
    if (empty($_POST["email"])) {
        $emailErr = "Email is required";
        $hasError = true;
    } else {
        $email = sanitizeInput($_POST["email"]);
        // Validate email
        if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
            $emailErr = "Invalid email format";
            $hasError = true;
        }
    }
    
    // Process Message field
    if (empty($_POST["message"])) {
        $messageErr = "Message is required";
        $hasError = true;
    } else {
        $message = sanitizeInput($_POST["message"]);
    }
    
    // If no errors, process the form
    if (!$hasError) {
        // Here you would typically save to database, send email, etc.
        // For this example, we'll just display a success message
        echo "<h2>Form Submission Successful!</h2>";
        echo "<p><strong>Name:</strong> " . $name . "</p>";
        echo "<p><strong>Email:</strong> " . $email . "</p>";
        echo "<p><strong>Message:</strong> " . $message . "</p>";
        
        // Example of saving to a file (in a real application, you might save to a database)
        $logData = date('Y-m-d H:i:s') . " | Name: " . $name . " | Email: " . $email . " | Message: " . $message . "\n";
        file_put_contents("form_submissions.log", $logData, FILE_APPEND | LOCK_EX);
        
        exit; // Stop processing after successful submission
    }
} else {
    // If not a POST request, initialize empty values
    $name = $email = $message = "";
    $nameErr = $emailErr = $messageErr = "";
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
        .error { color: #ff0000; }
        .form-group { margin-bottom: 15px; }
        label { display: block; margin-bottom: 5px; font-weight: bold; }
        input[type="text"], input[type="email"], textarea {
            width: 100%; padding: 8px; border: 1px solid #ccc; border-radius: 4px; box-sizing: border-box;
        }
        textarea { height: 100px; }
        input[type="submit"] {
            background-color: #4CAF50; color: white; padding: 12px 20px; border: none; border-radius: 4px; cursor: pointer;
        }
        input[type="submit"]:hover { background-color: #45a049; }
    </style>
</head>
<body>
    <h1>Contact Form</h1>
    <form method="post" action="<?php echo htmlspecialchars($_SERVER["PHP_SELF"]); ?>">
        <div class="form-group">
            <label for="name">Name:</label>
            <input type="text" id="name" name="name" value="<?php echo $name; ?>">
            <span class="error"><?php echo $nameErr; ?></span>
        </div>
        
        <div class="form-group">
            <label for="email">Email:</label>
            <input type="email" id="email" name="email" value="<?php echo $email; ?>">
            <span class="error"><?php echo $emailErr; ?></span>
        </div>
        
        <div class="form-group">
            <label for="message">Message:</label>
            <textarea id="message" name="message"><?php echo $message; ?></textarea>
            <span class="error"><?php echo $messageErr; ?></span>
        </div>
        
        <input type="submit" value="Submit">
    </form>
</body>
</html>