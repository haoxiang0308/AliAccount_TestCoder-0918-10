<?php
/**
 * MySQL Database Connection Script
 * This script demonstrates how to connect to a MySQL database using PHP
 */

// Database configuration
$host = 'localhost';        // Hostname of the MySQL server
$username = 'your_username'; // MySQL username
$password = 'your_password'; // MySQL password
$database = 'your_database'; // Database name
$port = 3306;              // Port number (default is 3306)

try {
    // Create a new PDO instance for database connection
    $pdo = new PDO("mysql:host=$host;port=$port;dbname=$database", $username, $password);
    
    // Set the PDO error mode to exception
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
    
    // If connection is successful, display a success message
    echo "Connected successfully to MySQL database!\n";
    
    // Example: Perform a simple query to test the connection
    $stmt = $pdo->query("SELECT VERSION()");
    $version = $stmt->fetch();
    echo "MySQL Server Version: " . $version[0] . "\n";
    
} catch(PDOException $e) {
    // If connection fails, display an error message
    echo "Connection failed: " . $e->getMessage() . "\n";
}

// Close the connection
$pdo = null;

?>