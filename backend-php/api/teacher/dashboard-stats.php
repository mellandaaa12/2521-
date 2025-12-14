<?php
/**
 * Teacher Dashboard Statistics API
 * GET: Get complete dashboard stats including courses, quizzes, and progress
 */

header('Content-Type: application/json');
header('Access-Control-Allow-Origin: *');
header('Access-Control-Allow-Methods: GET, OPTIONS');
header('Access-Control-Allow-Headers: Content-Type, Authorization');

// Handle preflight
if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    http_response_code(200);
    exit();
}

require_once '../../config/database.php';
require_once '../../includes/helpers.php';

// Only allow GET method
if ($_SERVER['REQUEST_METHOD'] !== 'GET') {
    http_response_code(405);
    echo json_encode([
        'success' => false,
        'message' => 'Method not allowed'
    ]);
    exit();
}

try {
    // Get Authorization header
    $headers = getallheaders();
    $token = null;
    
    if (isset($headers['Authorization'])) {
        $authHeader = $headers['Authorization'];
        if (preg_match('/Bearer\s+(.*)$/i', $authHeader, $matches)) {
            $token = $matches[1];
        }
    }
    
    if (!$token) {
        http_response_code(401);
        echo json_encode([
            'success' => false,
            'message' => 'Token tidak ditemukan'
        ]);
        exit();
    }
    
    // Verify token and get user_id
    $stmt = $pdo->prepare("
        SELECT user_id, role 
        FROM auth_tokens 
        WHERE token = ? 
        AND expires_at > NOW()
        AND is_active = 1
    ");
    $stmt->execute([$token]);
    $tokenData = $stmt->fetch(PDO::FETCH_ASSOC);
    
    if (!$tokenData) {
        http_response_code(401);
        echo json_encode([
            'success' => false,
            'message' => 'Token tidak valid atau sudah expired'
        ]);
        exit();
    }
    
    // Verify role is teacher
    if ($tokenData['role'] !== 'teacher') {
        http_response_code(403);
        echo json_encode([
            'success' => false,
            'message' => 'Akses ditolak. Hanya untuk guru.'
        ]);
        exit();
    }
    
    $user_id = $tokenData['user_id'];
    
    // Get total students count
    $stmt = $pdo->prepare("
        SELECT COUNT(DISTINCT ce.student_id) as total
        FROM course_enrollments ce
        JOIN courses c ON ce.course_id = c.id
        WHERE c.teacher_id = ?
    ");
    $stmt->execute([$user_id]);
    $totalStudents = $stmt->fetchColumn();
    
    // Get courses with progress
    $stmt = $pdo->prepare("
        SELECT 
            c.id,
            c.title,
            c.description,
            COUNT(DISTINCT ce.student_id) as enrolled_students
        FROM courses c
        LEFT JOIN course_enrollments ce ON c.id = ce.course_id
        WHERE c.teacher_id = ?
        GROUP BY c.id
        ORDER BY c.created_at DESC
    ");
    $stmt->execute([$user_id]);
    $courses = $stmt->fetchAll(PDO::FETCH_ASSOC);
    
    // Get quizzes with progress
    $stmt = $pdo->prepare("
        SELECT 
            q.id,
            q.title,
            q.description,
            q.time_limit,
            COUNT(DISTINCT qs.student_id) as completed_students
        FROM quizzes q
        LEFT JOIN quiz_submissions qs ON q.id = qs.quiz_id
        WHERE q.teacher_id = ?
        GROUP BY q.id
        ORDER BY q.created_at DESC
    ");
    $stmt->execute([$user_id]);
    $quizzes = $stmt->fetchAll(PDO::FETCH_ASSOC);
    
    // Calculate progress percentages
    foreach ($quizzes as &$quiz) {
        $quiz['total_students'] = (int)$totalStudents;
        $quiz['completed_students'] = (int)$quiz['completed_students'];
        $quiz['percentage'] = $totalStudents > 0 
            ? round(($quiz['completed_students'] / $totalStudents) * 100, 2) 
            : 0;
    }
    
    // Get recent activities
    $stmt = $pdo->prepare("
        SELECT 
            u.name as student_name,
            q.title as quiz_title,
            qs.score,
            qs.completed_at,
            CASE
                WHEN TIMESTAMPDIFF(MINUTE, qs.completed_at, NOW()) < 60 
                    THEN CONCAT(TIMESTAMPDIFF(MINUTE, qs.completed_at, NOW()), ' minutes ago')
                WHEN TIMESTAMPDIFF(HOUR, qs.completed_at, NOW()) < 24 
                    THEN CONCAT(TIMESTAMPDIFF(HOUR, qs.completed_at, NOW()), ' hours ago')
                ELSE CONCAT(TIMESTAMPDIFF(DAY, qs.completed_at, NOW()), ' days ago')
            END as time_ago
        FROM quiz_submissions qs
        JOIN users u ON qs.student_id = u.id
        JOIN quizzes q ON qs.quiz_id = q.id
        WHERE q.teacher_id = ?
        ORDER BY qs.completed_at DESC
        LIMIT 10
    ");
    $stmt->execute([$user_id]);
    $recentActivities = $stmt->fetchAll(PDO::FETCH_ASSOC);
    
    // Success response
    echo json_encode([
        'success' => true,
        'data' => [
            'total_students' => (int)$totalStudents,
            'total_courses' => count($courses),
            'total_quizzes' => count($quizzes),
            'courses' => $courses,
            'quizzes' => $quizzes,
            'recent_activities' => $recentActivities
        ],
        'message' => 'Dashboard stats retrieved successfully'
    ]);
    
} catch (PDOException $e) {
    http_response_code(500);
    echo json_encode([
        'success' => false,
        'message' => 'Database error: ' . $e->getMessage()
    ]);
} catch (Exception $e) {
    http_response_code(500);
    echo json_encode([
        'success' => false,
        'message' => 'Server error: ' . $e->getMessage()
    ]);
}
?>