<?php
require_once '../../config/database.php';
require_once '../../includes/cors.php';
require_once '../../includes/helpers.php';

$token = getAuthToken();

if (!$token) {
    sendResponse(false, [], 'Unauthorized');
}

$userData = validateToken($token);

if (!$userData) {
    sendResponse(false, [], 'Invalid token');
}

// In a real application, you might want to store tokens in database
// and mark them as invalid here. For now, we just send success response
// The frontend will remove the token from localStorage

sendResponse(true, [], 'Logout successful');
?>
