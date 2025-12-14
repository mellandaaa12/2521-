<?php
/**
 * Logout API
 * Method: POST
 * Headers: Authorization: Bearer {token}
 */

header("Access-Control-Allow-Origin: *");
header("Content-Type: application/json; charset=UTF-8");
header("Access-Control-Allow-Methods: POST");
header("Access-Control-Allow-Headers: Content-Type, Access-Control-Allow-Headers, Authorization, X-Requested-With");

// Handle preflight request
if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    http_response_code(200);
    exit();
}

require_once __DIR__ . '/../../config/database.php';
require_once __DIR__ . '/../../utils/response.php';
require_once __DIR__ . '/../../middleware/auth.php';

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    sendError("Method not allowed", 405);
}

try {
    $user = authenticateUser();
    
    $database = new Database();
    $db = $database->getConnection();
    
    $token = getAuthToken();
    
    // Hapus session dari database
    $query = "DELETE FROM user_sessions WHERE token = :token";
    $stmt = $db->prepare($query);
    $stmt->bindParam(":token", $token);
    $stmt->execute();
    
    sendSuccess([], "Logout berhasil");
    
} catch(Exception $e) {
    sendError("Logout gagal: " . $e->getMessage(), 500);
}
?>
