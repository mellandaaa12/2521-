<?php
/**
 * Authentication Middleware
 */

require_once __DIR__ . '/../config/database.php';
require_once __DIR__ . '/../utils/response.php';

function authenticateUser() {
    $token = getAuthToken();
    
    if (!$token) {
        sendError("Authentication token required", 401);
    }
    
    $database = new Database();
    $db = $database->getConnection();
    
    // Cek token di database (simplified - gunakan JWT di production)
    $query = "SELECT u.id, u.name, u.email, u.role, s.id as session_id 
              FROM users u 
              LEFT JOIN user_sessions s ON u.id = s.user_id 
              WHERE s.token = :token AND s.expires_at > NOW() 
              LIMIT 1";
    
    $stmt = $db->prepare($query);
    $stmt->bindParam(":token", $token);
    $stmt->execute();
    
    if ($stmt->rowCount() == 0) {
        sendError("Invalid or expired token", 401);
    }
    
    $user = $stmt->fetch(PDO::FETCH_ASSOC);
    return $user;
}

function requireRole($role) {
    $user = authenticateUser();
    
    if ($user['role'] !== $role) {
        sendError("Unauthorized access", 403);
    }
    
    return $user;
}
?>
