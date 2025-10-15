<?php
/**
 * Form Processing Script
 * Handles form submissions with validation and sanitization
 */

// Function to sanitize input data
function sanitizeInput($data) {
    $data = trim($data);
    $data = stripslashes($data);
    $data = htmlspecialchars($data);
    return $data;
}

// Check if the request method is POST
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    
    // Initialize an array to store form data
    $formData = array();
    $errors = array();
    
    // Process form fields (example fields: name, email, message)
    if (isset($_POST["name"])) {
        $name = sanitizeInput($_POST["name"]);
        if (empty($name)) {
            $errors[] = "Name is required";
        } else {
            $formData['name'] = $name;
        }
    }
    
    if (isset($_POST["email"])) {
        $email = sanitizeInput($_POST["email"]);
        if (empty($email)) {
            $errors[] = "Email is required";
        } else if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
            $errors[] = "Invalid email format";
        } else {
            $formData['email'] = $email;
        }
    }
    
    if (isset($_POST["message"])) {
        $message = sanitizeInput($_POST["message"]);
        if (empty($message)) {
            $errors[] = "Message is required";
        } else {
            $formData['message'] = $message;
        }
    }
    
    // If no errors, process the form data
    if (empty($errors)) {
        // Here you can save to database, send email, etc.
        // For this example, we'll save to a text file
        $logData = date('Y-m-d H:i:s') . " - " . 
                  "Name: " . $formData['name'] . ", " .
                  "Email: " . $formData['email'] . ", " .
                  "Message: " . $formData['message'] . "\n";
        
        // Save form data to a file
        file_put_contents("form_submissions.txt", $logData, FILE_APPEND | LOCK_EX);
        
        // Success response
        $success_message = "Form submitted successfully!";
    }
}
?>

<!DOCTYPE html>
<html>
<head>
    <title>Form Handler Example</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 40px; }
        .form-group { margin-bottom: 15px; }
        label { display: block; margin-bottom: 5px; }
        input, textarea { width: 100%; padding: 8px; }
        .error { color: red; }
        .success { color: green; }
        .btn { padding: 10px 15px; background: #007cba; color: white; border: none; cursor: pointer; }
    </style>
</head>
<body>
    <h2>Contact Form</h2>
    
    <?php if (isset($success_message)): ?>
        <div class="success"><?php echo $success_message; ?></div>
    <?php endif; ?>
    
    <?php if (!empty($errors)): ?>
        <div class="error">
            <ul>
            <?php foreach ($errors as $error): ?>
                <li><?php echo $error; ?></li>
            <?php endforeach; ?>
            </ul>
        </div>
    <?php endif; ?>
    
    <form method="post" action="<?php echo htmlspecialchars($_SERVER["PHP_SELF"]); ?>">
        <div class="form-group">
            <label for="name">Name:</label>
            <input type="text" id="name" name="name" value="<?php echo isset($_POST['name']) ? $name : ''; ?>">
        </div>
        
        <div class="form-group">
            <label for="email">Email:</label>
            <input type="email" id="email" name="email" value="<?php echo isset($_POST['email']) ? $email : ''; ?>">
        </div>
        
        <div class="form-group">
            <label for="message">Message:</label>
            <textarea id="message" name="message" rows="5"><?php echo isset($_POST['message']) ? $message : ''; ?></textarea>
        </div>
        
        <button type="submit" class="btn">Submit</button>
    </form>
</body>
</html>