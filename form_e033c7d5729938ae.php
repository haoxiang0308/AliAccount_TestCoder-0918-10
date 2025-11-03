<?php
// PHP script to handle form processing
// Random filename: form_e033c7d5729938ae.php

// Check if form was submitted
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // Process form data
    $name = isset($_POST['name']) ? htmlspecialchars($_POST['name']) : '';
    $email = isset($_POST['email']) ? htmlspecialchars($_POST['email']) : '';
    $message = isset($_POST['message']) ? htmlspecialchars($_POST['message']) : '';
    
    // Validate required fields
    $errors = [];
    if (empty($name)) {
        $errors[] = "Name is required";
    }
    if (empty($email)) {
        $errors[] = "Email is required";
    } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $errors[] = "Invalid email format";
    }
    
    // If no errors, save data or process
    if (empty($errors)) {
        // Example: Save to file
        $data = [
            'name' => $name,
            'email' => $email,
            'message' => $message,
            'timestamp' => date('Y-m-d H:i:s')
        ];
        
        // Write to a log file
        $log_entry = json_encode($data) . "\n";
        file_put_contents('form_submissions.log', $log_entry, FILE_APPEND | LOCK_EX);
        
        // Success response
        $success_message = "Form submitted successfully!";
    }
}

// Display form
?>
<!DOCTYPE html>
<html>
<head>
    <title>Form Handler</title>
</head>
<body>
    <h2>Contact Form</h2>
    
    <?php if (isset($errors) && !empty($errors)): ?>
        <div style="color: red;">
            <ul>
            <?php foreach ($errors as $error): ?>
                <li><?php echo $error; ?></li>
            <?php endforeach; ?>
            </ul>
        </div>
    <?php endif; ?>
    
    <?php if (isset($success_message)): ?>
        <div style="color: green;"><?php echo $success_message; ?></div>
    <?php endif; ?>
    
    <form method="post" action="">
        <div>
            <label for="name">Name:</label><br>
            <input type="text" id="name" name="name" value="<?php echo isset($_POST['name']) ? $name : ''; ?>" required><br>
        </div>
        
        <div>
            <label for="email">Email:</label><br>
            <input type="email" id="email" name="email" value="<?php echo isset($_POST['email']) ? $email : ''; ?>" required><br>
        </div>
        
        <div>
            <label for="message">Message:</label><br>
            <textarea id="message" name="message"><?php echo isset($_POST['message']) ? $message : ''; ?></textarea><br>
        </div>
        
        <input type="submit" value="Submit">
    </form>
</body>
</html>