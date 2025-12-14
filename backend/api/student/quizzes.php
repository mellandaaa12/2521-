<?php
/**
 * Student Quizzes List API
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
    $user = requireRole('student');
    
    $database = new Database();
    $db = $database->getConnection();
    
    // Get available quizzes
    $query = "SELECT q.id, q.title, q.description, u.name as teacher_name,
              (SELECT COUNT(*) FROM questions WHERE quiz_id = q.id) as total_questions,
              (SELECT score FROM quiz_attempts WHERE quiz_id = q.id AND student_id = :user_id ORDER BY completed_at DESC LIMIT 1) as last_score
              FROM quizzes q
              JOIN users u ON q.teacher_id = u.id
              WHERE q.is_active = 1
              ORDER BY q.created_at DESC";
    
    $stmt = $db->prepare($query);
    $stmt->bindParam(":user_id", $user['id']);
    $stmt->execute();
    
    $quizzes = $stmt->fetchAll(PDO::FETCH_ASSOC);
    
    sendSuccess([
        "quizzes" => $quizzes
    ], "Quizzes retrieved successfully");
    
} catch(Exception $e) {
    sendError("Failed to load quizzes: " . $e->getMessage(), 500);
}
?>
