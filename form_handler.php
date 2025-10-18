<?php
// PHP script to handle form processing
// This script processes form data and saves it to a file

// Generate a random filename for the output
$output_filename = '/workspace/form_data_' . uniqid() . '.txt';

// Check if form was submitted
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Get form data
    $name = isset($_POST['name']) ? htmlspecialchars($_POST['name']) : '';
    $email = isset($_POST['email']) ? htmlspecialchars($_POST['email']) : '';
    $message = isset($_POST['message']) ? htmlspecialchars($_POST['message']) : '';
    
    // Validate required fields
    if (!empty($name) && !empty($email)) {
        // Prepare data to save
        $form_data = "Name: $name\n";
        $form_data .= "Email: $email\n";
        $form_data .= "Message: $message\n";
        $form_data .= "Submitted at: " . date('Y-m-d H:i:s') . "\n";
        $form_data .= "------------------------\n";
        
        // Save to file
        file_put_contents($output_filename, $form_data, FILE_APPEND | LOCK_EX);
        
        echo "<h2>Form submitted successfully!</h2>";
        echo "<p>Data saved to: $output_filename</p>";
        echo "<p><a href='form.html'>Submit another form</a></p>";
    } else {
        echo "<h2>Error: Please fill in all required fields.</h2>";
        echo "<p><a href='form.html'>Go back to form</a></p>";
    }
} else {
    // If accessed directly without POST, show an error
    echo "<h2>Access denied. Please submit the form.</h2>";
    echo "<p><a href='form.html'>Go to form</a></p>";
}
?>