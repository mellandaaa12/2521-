<?php
header('Content-Type: application/json');
header('Access-Control-Allow-Origin: *');
header('Access-Control-Allow-Methods: GET, POST, OPTIONS');
header('Access-Control-Allow-Headers: Content-Type, Authorization');

if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    http_response_code(200);
    exit();
}

require_once __DIR__ . '/../config/database.php';

// Get authorization header
$headers = getallheaders();
$token = isset($headers['Authorization']) ? str_replace('Bearer ', '', $headers['Authorization']) : null;

if (!$token) {
    http_response_code(401);
    echo json_encode(['success' => false, 'message' => 'No token provided']);
    exit();
}

try {
    $database = new Database();
    $pdo = $database->getConnection();
    
    // Verify token and get user
    $stmt = $pdo->prepare("SELECT id, name, email, role FROM users WHERE id = ? AND role = 'student'");
    $stmt->execute([$token]); // Using simple token = user_id for demo
    $user = $stmt->fetch(PDO::FETCH_ASSOC);
    
    if (!$user) {
        http_response_code(401);
        echo json_encode(['success' => false, 'message' => 'Invalid token or not a student']);
        exit();
    }
    
    $student_id = $user['id'];
    
    // Get enrolled teachers
    $stmt = $pdo->prepare("
        SELECT COUNT(*) as teacher_count
        FROM teacher_students
        WHERE student_id = ? AND status = 'active'
    ");
    $stmt->execute([$student_id]);
    $enrollment = $stmt->fetch(PDO::FETCH_ASSOC);
    $is_enrolled = $enrollment['teacher_count'] > 0;
    
    // Get courses from enrolled teachers
    $courses = [];
    if ($is_enrolled) {
        $stmt = $pdo->prepare("
            SELECT 
                c.id,
                c.title,
                c.description,
                COUNT(DISTINCT q.id) as quiz_count,
                u.name as teacher_name
            FROM courses c
            JOIN users u ON c.teacher_id = u.id
            JOIN teacher_students ts ON ts.teacher_id = u.id
            LEFT JOIN quizzes q ON q.course_id = c.id
            WHERE ts.student_id = ? AND ts.status = 'active'
            GROUP BY c.id, c.title, c.description, u.name
            ORDER BY c.created_at DESC
            LIMIT 6
        ");
        $stmt->execute([$student_id]);
        $courses = $stmt->fetchAll(PDO::FETCH_ASSOC);
    }
    
    // Get assignments with deadlines (for calendar)
    $assignments = [];
    if ($is_enrolled) {
        $stmt = $pdo->prepare("
            SELECT 
                a.id,
                a.title,
                a.description,
                a.due_date,
                c.title as course_title,
                u.name as teacher_name,
                asub.id as submission_id,
                asub.status as submission_status,
                CASE
                    WHEN asub.id IS NOT NULL THEN 'submitted'
                    WHEN a.due_date < CURDATE() THEN 'overdue'
                    WHEN a.due_date = CURDATE() THEN 'due_today'
                    ELSE 'pending'
                END as assignment_status
            FROM assignments a
            JOIN users u ON a.teacher_id = u.id
            JOIN teacher_students ts ON ts.teacher_id = u.id
            LEFT JOIN courses c ON a.course_id = c.id
            LEFT JOIN assignment_submissions asub ON asub.assignment_id = a.id AND asub.student_id = ?
            WHERE ts.student_id = ? AND ts.status = 'active'
            ORDER BY a.due_date ASC
        ");
        $stmt->execute([$student_id, $student_id]);
        $assignments = $stmt->fetchAll(PDO::FETCH_ASSOC);
    }
    
    // Get recent notifications
    $notifications = [];
    if ($is_enrolled) {
        $stmt = $pdo->prepare("
            SELECT 
                n.id,
                n.type,
                n.title,
                n.message,
                n.is_read,
                n.created_at,
                CASE
                    WHEN TIMESTAMPDIFF(MINUTE, n.created_at, NOW()) < 60 
                        THEN CONCAT(TIMESTAMPDIFF(MINUTE, n.created_at, NOW()), ' minutes ago')
                    WHEN TIMESTAMPDIFF(HOUR, n.created_at, NOW()) < 24 
                        THEN CONCAT(TIMESTAMPDIFF(HOUR, n.created_at, NOW()), ' hours ago')
                    ELSE DATE_FORMAT(n.created_at, '%a, %d %b %Y')
                END as time_display
            FROM notifications n
            WHERE n.user_id = ?
            ORDER BY n.created_at DESC
            LIMIT 10
        ");
        $stmt->execute([$student_id]);
        $notifications = $stmt->fetchAll(PDO::FETCH_ASSOC);
    }
    
    // Prepare calendar data with deadline markers
    $calendar_deadlines = [];
    foreach ($assignments as $assignment) {
        $date_key = date('Y-m-d', strtotime($assignment['due_date']));
        if (!isset($calendar_deadlines[$date_key])) {
            $calendar_deadlines[$date_key] = [];
        }
        $calendar_deadlines[$date_key][] = [
            'title' => $assignment['title'],
            'course' => $assignment['course_title'],
            'status' => $assignment['assignment_status']
        ];
    }
    
    echo json_encode([
        'success' => true,
        'data' => [
            'student' => [
                'id' => $user['id'],
                'name' => $user['name'],
                'email' => $user['email']
            ],
            'is_enrolled' => $is_enrolled,
            'courses' => $courses,
            'assignments' => $assignments,
            'calendar_deadlines' => $calendar_deadlines,
            'notifications' => $notifications
        ]
    ]);
    
} catch (PDOException $e) {
    http_response_code(500);
    echo json_encode([
        'success' => false,
        'message' => 'Database error: ' . $e->getMessage()
    ]);
}
