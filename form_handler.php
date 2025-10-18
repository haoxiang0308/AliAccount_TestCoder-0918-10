<?php
// PHP script to handle form processing
// This script processes form data and saves it

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Process form data
    $name = isset($_POST['name']) ? htmlspecialchars($_POST['name']) : '';
    $email = isset($_POST['email']) ? htmlspecialchars($_POST['email']) : '';
    $message = isset($_POST['message']) ? htmlspecialchars($_POST['message']) : '';
    
    // Validate required fields
    if (empty($name) || empty($email)) {
        echo json_encode(['status' => 'error', 'message' => 'Name and email are required']);
        exit;
    }
    
    // Basic email validation
    if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        echo json_encode(['status' => 'error', 'message' => 'Invalid email format']);
        exit;
    }
    
    // Prepare data for saving
    $data = [
        'name' => $name,
        'email' => $email,
        'message' => $message,
        'timestamp' => date('Y-m-d H:i:s')
    ];
    
    // Save to a file (in JSON format)
    $filename = 'form_data_' . date('Y-m-d') . '.json';
    $file_path = __DIR__ . '/' . $filename;
    
    $existing_data = [];
    if (file_exists($file_path)) {
        $existing_data = json_decode(file_get_contents($file_path), true) ?: [];
    }
    
    $existing_data[] = $data;
    
    // Write data back to file
    if (file_put_contents($file_path, json_encode($existing_data, JSON_PRETTY_PRINT))) {
        echo json_encode(['status' => 'success', 'message' => 'Form data saved successfully']);
    } else {
        echo json_encode(['status' => 'error', 'message' => 'Failed to save form data']);
    }
} else {
    // Display a simple form for testing
    ?>
    <!DOCTYPE html>
    <html>
    <head>
        <title>Form Handler</title>
    </head>
    <body>
        <h2>Contact Form</h2>
        <form method="post" action="">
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
}
?>