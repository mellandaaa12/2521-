<?php
/**
 * Leaderboard API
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
    $user = authenticateUser();
    
    $database = new Database();
    $db = $database->getConnection();
    
    // Get top students
    $query = "SELECT u.id, u.name, s.total_points, s.level,
              (SELECT COUNT(*) FROM quiz_attempts WHERE student_id = u.id) as completed_quizzes
              FROM users u
              JOIN students s ON u.id = s.user_id
              WHERE u.role = 'student'
              ORDER BY s.total_points DESC
              LIMIT 50";
    
    $stmt = $db->prepare($query);
    $stmt->execute();
    
    $leaderboard = $stmt->fetchAll(PDO::FETCH_ASSOC);
    
    // Add ranking
    $rank = 1;
    foreach ($leaderboard as &$entry) {
        $entry['rank'] = $rank++;
    }
    
    sendSuccess([
        "leaderboard" => $leaderboard
    ], "Leaderboard retrieved successfully");
    
} catch(Exception $e) {
    sendError("Failed to load leaderboard: " . $e->getMessage(), 500);
}
?>
