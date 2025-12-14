<?php
// Helper functions

function sendResponse($success, $data = [], $message = '') {
    echo json_encode([
        'success' => $success,
        'data' => $data,
        'message' => $message
    ]);
    exit();
}

function getJSONInput() {
    return json_decode(file_get_contents('php://input'), true);
}

function generateToken($userId, $email) {
    return base64_encode($userId . '|' . $email . '|' . time());
}

function validateToken($token) {
    $decoded = base64_decode($token);
    $parts = explode('|', $decoded);
    
    if (count($parts) !== 3) {
        return false;
    }
    
    return [
        'user_id' => $parts[0],
        'email' => $parts[1],
        'timestamp' => $parts[2]
    ];
}

function getAuthToken() {
    $headers = getallheaders();
    if (isset($headers['Authorization'])) {
        return str_replace('Bearer ', '', $headers['Authorization']);
    }
    return null;
}

function requireAuth() {
    $token = getAuthToken();
    
    if (!$token) {
        sendResponse(false, [], 'Unauthorized - No token provided');
    }
    
    $userData = validateToken($token);
    
    if (!$userData) {
        sendResponse(false, [], 'Unauthorized - Invalid token');
    }
    
    return $userData;
}
?>
