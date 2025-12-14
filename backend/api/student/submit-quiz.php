<?php
/**
 * Submit Quiz API
 * Method: POST
 * Headers: Authorization: Bearer {token}
 * Body: { "quiz_id": 1, "answers": [{"question_id": 1, "answer_id": 2}, ...] }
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
    $user = requireRole('student');
    
    $database = new Database();
    $db = $database->getConnection();
    
    $data = json_decode(file_get_contents("php://input"));
    
    validateRequired(['quiz_id', 'answers'], $data);
    
    // Calculate score
    $total_points = 0;
    $max_points = 0;
    
    foreach ($data->answers as $answer) {
        // Get question points
        $question_query = "SELECT points FROM questions WHERE id = :question_id";
        $question_stmt = $db->prepare($question_query);
        $question_stmt->bindParam(":question_id", $answer->question_id);
        $question_stmt->execute();
        $question = $question_stmt->fetch(PDO::FETCH_ASSOC);
        
        $max_points += $question['points'];
        
        // Check if answer is correct
        $answer_query = "SELECT is_correct FROM answers WHERE id = :answer_id AND question_id = :question_id";
        $answer_stmt = $db->prepare($answer_query);
        $answer_stmt->bindParam(":answer_id", $answer->answer_id);
        $answer_stmt->bindParam(":question_id", $answer->question_id);
        $answer_stmt->execute();
        $answer_data = $answer_stmt->fetch(PDO::FETCH_ASSOC);
        
        if ($answer_data && $answer_data['is_correct'] == 1) {
            $total_points += $question['points'];
        }
    }
    
    // Calculate percentage
    $score = ($max_points > 0) ? ($total_points / $max_points) * 100 : 0;
    
    // Save quiz attempt
    $attempt_query = "INSERT INTO quiz_attempts (student_id, quiz_id, score, total_points) VALUES (:student_id, :quiz_id, :score, :total_points)";
    $attempt_stmt = $db->prepare($attempt_query);
    $attempt_stmt->bindParam(":student_id", $user['id']);
    $attempt_stmt->bindParam(":quiz_id", $data->quiz_id);
    $attempt_stmt->bindParam(":score", $score);
    $attempt_stmt->bindParam(":total_points", $total_points);
    $attempt_stmt->execute();
    
    // Update student total points
    $update_query = "UPDATE students SET total_points = total_points + :points WHERE user_id = :user_id";
    $update_stmt = $db->prepare($update_query);
    $update_stmt->bindParam(":points", $total_points);
    $update_stmt->bindParam(":user_id", $user['id']);
    $update_stmt->execute();
    
    // Update level based on points
    $level_query = "UPDATE students SET level = FLOOR(total_points / 100) + 1 WHERE user_id = :user_id";
    $level_stmt = $db->prepare($level_query);
    $level_stmt->bindParam(":user_id", $user['id']);
    $level_stmt->execute();
    
    sendSuccess([
        "score" => round($score, 2),
        "total_points" => $total_points,
        "max_points" => $max_points
    ], "Quiz submitted successfully");
    
} catch(Exception $e) {
    sendError("Failed to submit quiz: " . $e->getMessage(), 500);
}
?>
