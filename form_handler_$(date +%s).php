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

    // Process name field
    if (isset($_POST["name"])) {
        $name = sanitizeInput($_POST["name"]);
        if (empty($name)) {
            $errors[] = "Name is required";
        } else {
            $formData['name'] = $name;
        }
    }

    // Process email field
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

    // Process message field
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
        // Here you could save to a database, send an email, etc.
        // For this example, we'll just save to a file
        $logData = date('Y-m-d H:i:s') . " - Name: " . $formData['name'] . 
                  ", Email: " . $formData['email'] . ", Message: " . $formData['message'] . "\n";
        
        // Save form data to a log file
        file_put_contents("form_submissions.log", $logData, FILE_APPEND | LOCK_EX);
        
        // Success response
        $success_message = "Form submitted successfully!";
    }
}

// Generate a random filename for this script
$random_filename = 'form_handler_' . time() . '_' . rand(1000, 9999) . '.php';
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Form Handler</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 40px; }
        .form-group { margin-bottom: 15px; }
        label { display: block; margin-bottom: 5px; }
        input, textarea { width: 100%; padding: 8px; }
        .error { color: red; }
        .success { color: green; }
        button { padding: 10px 15px; background: #007cba; color: white; border: none; cursor: pointer; }
    </style>
</head>
<body>
    <h1>Form Submission Example</h1>
    
    <?php if (isset($errors) && !empty($errors)): ?>
        <div class="error">
            <ul>
            <?php foreach ($errors as $error): ?>
                <li><?php echo $error; ?></li>
            <?php endforeach; ?>
            </ul>
        </div>
    <?php endif; ?>
    
    <?php if (isset($success_message)): ?>
        <div class="success"><?php echo $success_message; ?></div>
    <?php endif; ?>
    
    <form method="post" action="<?php echo htmlspecialchars($_SERVER["PHP_SELF"]); ?>">
        <div class="form-group">
            <label for="name">Name:</label>
            <input type="text" id="name" name="name" value="<?php echo isset($_POST['name']) ? $formData['name'] : ''; ?>">
        </div>
        
        <div class="form-group">
            <label for="email">Email:</label>
            <input type="email" id="email" name="email" value="<?php echo isset($_POST['email']) ? $formData['email'] : ''; ?>">
        </div>
        
        <div class="form-group">
            <label for="message">Message:</label>
            <textarea id="message" name="message" rows="5"><?php echo isset($_POST['message']) ? $formData['message'] : ''; ?></textarea>
        </div>
        
        <button type="submit">Submit</button>
    </form>
    
    <p><small>Form handler script saved as: <?php echo $random_filename; ?></small></p>
</body>
</html>