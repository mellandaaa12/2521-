<?php
require_once '../../config/database.php';
require_once '../../includes/cors.php';
require_once '../../includes/helpers.php';

$conn = getDBConnection();
$input = getJSONInput();

// Validate input
if (!isset($input['email']) || !isset($input['password'])) {
    sendResponse(false, [], 'Email and password are required');
}

$email = $conn->real_escape_string($input['email']);
$password = $input['password'];

// Find user
$sql = "SELECT * FROM users WHERE email = '$email'";
$result = $conn->query($sql);

if ($result->num_rows === 0) {
    sendResponse(false, [], 'Invalid email or password');
}

$user = $result->fetch_assoc();

// Verify password
if (!password_verify($password, $user['password'])) {
    sendResponse(false, [], 'Invalid email or password');
}

// Generate token
$token = generateToken($user['id'], $user['email']);

sendResponse(true, [
    'token' => $token,
    'user' => [
        'id' => $user['id'],
        'name' => $user['name'],
        'email' => $user['email'],
        'role' => $user['role'],
        'institution' => $user['institution'],
        'level' => $user['level'],
        'points' => $user['points']
    ]
], 'Login successful');

$conn->close();
?>
