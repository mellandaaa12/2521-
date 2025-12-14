<?php
header('Access-Control-Allow-Origin: *');
header('Access-Control-Allow-Methods: POST, OPTIONS');
header('Access-Control-Allow-Headers: Content-Type, Authorization');
header('Content-Type: application/json');

if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    http_response_code(200);
    exit();
}

require_once '../../config/database.php';
require_once '../../middleware/auth.php';

// Verify authentication
$auth = authenticate();
if (!$auth['success']) {
    echo json_encode($auth);
    exit();
}

$teacher_id = $auth['user_id'];
$role = $auth['role'];

// Verify teacher role
if ($role !== 'teacher') {
    echo json_encode([
        'success' => false,
        'message' => 'Access denied. Teacher only.'
    ]);
    exit();
}

// Get POST data
$data = json_decode(file_get_contents("php://input"));

if (!isset($data->notification_ids) || !is_array($data->notification_ids)) {
    echo json_encode([
        'success' => false,
        'message' => 'Invalid notification IDs'
    ]);
    exit();
}

try {
    $database = new Database();
    $db = $database->getConnection();

    // Build placeholders for IN clause
    $placeholders = str_repeat('?,', count($data->notification_ids) - 1) . '?';
    
    // Delete notifications (only if they belong to this teacher)
    $query = "DELETE FROM notifications 
              WHERE id IN ($placeholders) 
              AND teacher_id = ?";

    $stmt = $db->prepare($query);
    
    // Bind notification IDs
    $params = $data->notification_ids;
    $params[] = $teacher_id; // Add teacher_id at the end
    
    $stmt->execute($params);

    $deleted_count = $stmt->rowCount();

    echo json_encode([
        'success' => true,
        'message' => "Successfully deleted $deleted_count notification(s)",
        'deleted_count' => $deleted_count
    ]);

} catch (PDOException $e) {
    echo json_encode([
        'success' => false,
        'message' => 'Database error: ' . $e->getMessage()
    ]);
}
