<?php
// Database configuration
define('DB_HOST', 'localhost');
define('DB_USER', 'root');        // Sesuaikan dengan user MySQL Anda
define('DB_PASS', '');            // Sesuaikan dengan password MySQL Anda
define('DB_NAME', 'queez_learning');

// Create connection
function getDBConnection() {
    $conn = new mysqli(DB_HOST, DB_USER, DB_PASS, DB_NAME);
    
    if ($conn->connect_error) {
        die(json_encode([
            'success' => false,
            'message' => 'Database connection failed: ' . $conn->connect_error
        ]));
    }
    
    $conn->set_charset("utf8mb4");
    return $conn;
}
?>
