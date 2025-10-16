<?php
// PHP script to handle form processing
// This script processes a simple contact form with name, email, and message fields

// Set the content type to HTML
header('Content-Type: text/html; charset=utf-8');

// Define the file to store form submissions
$dataFile = 'form_submissions.txt';

// Function to sanitize input data
function sanitizeInput($data) {
    $data = trim($data);
    $data = stripslashes($data);
    $data = htmlspecialchars($data);
    return $data;
}

// Check if the form was submitted using POST method
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // Initialize variables
    $name = $email = $message = "";
    $nameErr = $emailErr = $messageErr = "";
    $hasError = false;
    
    // Process name field
    if (empty($_POST["name"])) {
        $nameErr = "Name is required";
        $hasError = true;
    } else {
        $name = sanitizeInput($_POST["name"]);
        // Check if name only contains letters and whitespace
        if (!preg_match("/^[a-zA-Z-' ]*$/", $name)) {
            $nameErr = "Only letters and white space allowed";
            $hasError = true;
        }
    }
    
    // Process email field
    if (empty($_POST["email"])) {
        $emailErr = "Email is required";
        $hasError = true;
    } else {
        $email = sanitizeInput($_POST["email"]);
        // Check if email address is well-formed
        if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
            $emailErr = "Invalid email format";
            $hasError = true;
        }
    }
    
    // Process message field
    if (empty($_POST["message"])) {
        $messageErr = "Message is required";
        $hasError = true;
    } else {
        $message = sanitizeInput($_POST["message"]);
    }
    
    // If there are no errors, save the data
    if (!$hasError) {
        // Prepare data for saving
        $submissionData = array(
            'timestamp' => date('Y-m-d H:i:s'),
            'name' => $name,
            'email' => $email,
            'message' => $message
        );
        
        // Convert to JSON string
        $jsonString = json_encode($submissionData) . "\n";
        
        // Save to file
        if (file_put_contents($dataFile, $jsonString, FILE_APPEND | LOCK_EX)) {
            $successMessage = "Form submitted successfully!";
        } else {
            $errorMessage = "Error saving form data.";
        }
    }
} else {
    // If not a POST request, initialize variables
    $name = $email = $message = "";
    $nameErr = $emailErr = $messageErr = "";
    $hasError = false;
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Form Handler</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            max-width: 600px;
            margin: 50px auto;
            padding: 20px;
        }
        .error {
            color: #e74c3c;
            font-size: 0.9em;
        }
        .success {
            color: #27ae60;
            font-size: 1.1em;
            margin: 10px 0;
        }
        .form-group {
            margin-bottom: 15px;
        }
        label {
            display: block;
            margin-bottom: 5px;
            font-weight: bold;
        }
        input[type="text"], input[type="email"], textarea {
            width: 100%;
            padding: 8px;
            border: 1px solid #ccc;
            border-radius: 4px;
            box-sizing: border-box;
        }
        textarea {
            height: 100px;
        }
        input[type="submit"] {
            background-color: #3498db;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }
        input[type="submit"]:hover {
            background-color: #2980b9;
        }
    </style>
</head>
<body>
    <h1>Contact Form</h1>
    
    <?php if (isset($successMessage)): ?>
        <div class="success"><?php echo $successMessage; ?></div>
    <?php endif; ?>
    
    <?php if (isset($errorMessage)): ?>
        <div class="error"><?php echo $errorMessage; ?></div>
    <?php endif; ?>
    
    <form method="post" action="<?php echo htmlspecialchars($_SERVER["PHP_SELF"]);?>">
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
    
    <h2>Form Submissions</h2>
    <p>This section shows the saved form submissions:</p>
    <pre><?php
        if (file_exists($dataFile)) {
            echo htmlspecialchars(file_get_contents($dataFile));
        } else {
            echo "No submissions yet.";
        }
    ?></pre>
</body>
</html>