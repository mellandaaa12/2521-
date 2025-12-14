<?php
/**
 * Create Quiz API
 * Method: POST
 * Headers: Authorization: Bearer {token}
 * Body: { 
 *   "title": "", 
 *   "description": "",
 *   "questions": [
 *     {
 *       "question_text": "",
 *       "question_type": "multiple_choice",
 *       "points": 10,
 *       "answers": [
 *         {"answer_text": "", "is_correct": true},
 *         {"answer_text": "", "is_correct": false}
 *       ]
 *     }
 *   ]
 * }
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
    $user = requireRole('teacher');
    
    $database = new Database();
    $db = $database->getConnection();
    
    $data = json_decode(file_get_contents("php://input"));
    
    validateRequired(['title', 'questions'], $data);
    
    // Begin transaction
    $db->beginTransaction();
    
    // Insert quiz
    $quiz_query = "INSERT INTO quizzes (teacher_id, title, description, is_active) VALUES (:teacher_id, :title, :description, 1)";
    $quiz_stmt = $db->prepare($quiz_query);
    $quiz_stmt->bindParam(":teacher_id", $user['id']);
    $quiz_stmt->bindParam(":title", $data->title);
    $description = $data->description ?? '';
    $quiz_stmt->bindParam(":description", $description);
    $quiz_stmt->execute();
    
    $quiz_id = $db->lastInsertId();
    
    // Insert questions and answers
    $order_number = 1;
    foreach ($data->questions as $question) {
        $question_query = "INSERT INTO questions (quiz_id, question_text, question_type, points, order_number) 
                          VALUES (:quiz_id, :question_text, :question_type, :points, :order_number)";
        $question_stmt = $db->prepare($question_query);
        $question_stmt->bindParam(":quiz_id", $quiz_id);
        $question_stmt->bindParam(":question_text", $question->question_text);
        $question_type = $question->question_type ?? 'multiple_choice';
        $question_stmt->bindParam(":question_type", $question_type);
        $points = $question->points ?? 10;
        $question_stmt->bindParam(":points", $points);
        $question_stmt->bindParam(":order_number", $order_number);
        $question_stmt->execute();
        
        $question_id = $db->lastInsertId();
        
        // Insert answers
        if (isset($question->answers)) {
            foreach ($question->answers as $answer) {
                $answer_query = "INSERT INTO answers (question_id, answer_text, is_correct) VALUES (:question_id, :answer_text, :is_correct)";
                $answer_stmt = $db->prepare($answer_query);
                $answer_stmt->bindParam(":question_id", $question_id);
                $answer_stmt->bindParam(":answer_text", $answer->answer_text);
                $is_correct = $answer->is_correct ?? false;
                $answer_stmt->bindParam(":is_correct", $is_correct);
                $answer_stmt->execute();
            }
        }
        
        $order_number++;
    }
    
    // Commit transaction
    $db->commit();
    
    sendSuccess([
        "quiz_id" => $quiz_id
    ], "Quiz berhasil dibuat", 201);
    
} catch(Exception $e) {
    if ($db->inTransaction()) {
        $db->rollBack();
    }
    sendError("Failed to create quiz: " . $e->getMessage(), 500);
}
?>
