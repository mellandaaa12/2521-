<?php
require_once '../../config/database.php';
require_once '../../includes/cors.php';
require_once '../../includes/helpers.php';

$conn = getDBConnection();
$input = getJSONInput();

// Validate input
if (!isset($input['name']) || !isset($input['email']) || !isset($input['password']) || !isset($input['role'])) {
    sendResponse(false, [], 'All fields are required');
}

$name = $conn->real_escape_string($input['name']);
$email = $conn->real_escape_string($input['email']);
$password = password_hash($input['password'], PASSWORD_BCRYPT);
$role = $conn->real_escape_string($input['role']);
$institution = isset($input['institution']) ? $conn->real_escape_string($input['institution']) : null;
$level = isset($input['level']) ? $conn->real_escape_string($input['level']) : null;

// Validate email format
if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
    sendResponse(false, [], 'Invalid email format');
}

// Validate role
if (!in_array($role, ['student', 'teacher'])) {
    sendResponse(false, [], 'Invalid role. Must be student or teacher');
}

// Check if email already exists
$checkEmail = $conn->query("SELECT id FROM users WHERE email = '$email'");
if ($checkEmail->num_rows > 0) {
    sendResponse(false, [], 'Email already registered');
}

// Insert new user
$sql = "INSERT INTO users (name, email, password, role, institution, level) 
        VALUES ('$name', '$email', '$password', '$role', " . 
        ($institution ? "'$institution'" : "NULL") . ", " . 
        ($level ? "'$level'" : "NULL") . ")";

if ($conn->query($sql)) {
    $userId = $conn->insert_id;
    $token = generateToken($userId, $email);
    
    sendResponse(true, [
        'token' => $token,
        'user' => [
            'id' => $userId,
            'name' => $name,
            'email' => $email,
            'role' => $role,
            'institution' => $institution,
            'level' => $level,
            'points' => 0
        ]
    ], 'Registration successful');
} else {
    sendResponse(false, [], 'Registration failed: ' . $conn->error);
}

$conn->close();
?>
