<?php
/**
 * Get Students List API
 * Method: GET
 * Headers: Authorization: Bearer {token}
 */

header("Access-Control-Allow-Origin: *");
header("Content-Type: application/json; charset=UTF-8");
header("Access-Control-Allow-Methods: GET");
header("Access-Control-Allow-Headers: Content-Type, Access-Control-Allow-Headers, Authorization, X-Requested-With");

// Handle preflight request
if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    http_response_code(200);
    exit();
}

require_once __DIR__ . '/../../config/database.php';
require_once __DIR__ . '/../../utils/response.php';
require_once __DIR__ . '/../../middleware/auth.php';

if ($_SERVER['REQUEST_METHOD'] !== 'GET') {
    sendError("Method not allowed", 405);
}

try {
    $user = requireRole('teacher');
    
    $database = new Database();
    $db = $database->getConnection();
    
    // Get all students with their stats
    $query = "SELECT u.id, u.name, u.email, s.total_points, s.level, s.leaderboard_position,
              (SELECT COUNT(*) FROM quiz_attempts WHERE student_id = u.id) as completed_quizzes,
              (SELECT AVG(score) FROM quiz_attempts WHERE student_id = u.id) as avg_score
              FROM users u
              JOIN students s ON u.id = s.user_id
              WHERE u.role = 'student'
              ORDER BY s.total_points DESC";
    
    $stmt = $db->prepare($query);
    $stmt->execute();
    
    $students = $stmt->fetchAll(PDO::FETCH_ASSOC);
    
    sendSuccess([
        "students" => $students
    ], "Students retrieved successfully");
    
} catch(Exception $e) {
    sendError("Failed to load students: " . $e->getMessage(), 500);
}
?>
