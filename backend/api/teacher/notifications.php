<?php
header('Access-Control-Allow-Origin: *');
header('Access-Control-Allow-Methods: GET, OPTIONS');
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

try {
    $database = new Database();
    $db = $database->getConnection();

    // Get notifications for this teacher
    $query = "SELECT 
                n.id,
                n.type,
                n.title,
                n.message,
                n.is_read,
                n.created_at,
                s.name as student_name,
                c.title as course_title,
                CASE 
                    WHEN DATE(n.created_at) = CURDATE() THEN CONCAT('Hari ini, ', TIME_FORMAT(n.created_at, '%H:%i'))
                    WHEN DATE(n.created_at) = CURDATE() - INTERVAL 1 DAY THEN CONCAT('Kemarin, ', TIME_FORMAT(n.created_at, '%H:%i'))
                    WHEN WEEK(n.created_at) = WEEK(CURDATE()) THEN DATE_FORMAT(n.created_at, '%W, %H:%i')
                    ELSE DATE_FORMAT(n.created_at, '%e %b %Y')
                END as time_display
              FROM notifications n
              LEFT JOIN users s ON n.student_id = s.id
              LEFT JOIN courses c ON n.course_id = c.id
              WHERE n.teacher_id = :teacher_id
              ORDER BY n.created_at DESC
              LIMIT 50";

    $stmt = $db->prepare($query);
    $stmt->bindParam(':teacher_id', $teacher_id);
    $stmt->execute();

    $notifications = $stmt->fetchAll(PDO::FETCH_ASSOC);

    // Count unread
    $unread_query = "SELECT COUNT(*) as unread_count 
                     FROM notifications 
                     WHERE teacher_id = :teacher_id AND is_read = 0";
    $unread_stmt = $db->prepare($unread_query);
    $unread_stmt->bindParam(':teacher_id', $teacher_id);
    $unread_stmt->execute();
    $unread_result = $unread_stmt->fetch(PDO::FETCH_ASSOC);

    echo json_encode([
        'success' => true,
        'data' => [
            'notifications' => $notifications,
            'unread_count' => $unread_result['unread_count']
        ]
    ]);

} catch (PDOException $e) {
    echo json_encode([
        'success' => false,
        'message' => 'Database error: ' . $e->getMessage()
    ]);
}
