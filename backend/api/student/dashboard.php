<?php
/**
 * Student Dashboard API - COMPLETE VERSION
 * Method: GET
 * Headers: Authorization: Bearer {token}
 * Returns: Full dashboard data matching frontend expectations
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
    
    // ============================================
    // 1. GET STUDENT BASIC INFO
    // ============================================
    $student_data = [
        'id' => $user['id'],
        'name' => $user['name'],
        'email' => $user['email']
    ];
    
    // ============================================
    // 2. CHECK IF ENROLLED IN ANY COURSE
    // ============================================
    $enrollment_check = "SELECT COUNT(*) as count FROM course_enrollments WHERE student_id = :user_id";
    $enrollment_stmt = $db->prepare($enrollment_check);
    $enrollment_stmt->bindParam(":user_id", $user['id']);
    $enrollment_stmt->execute();
    $enrollment_result = $enrollment_stmt->fetch(PDO::FETCH_ASSOC);
    $is_enrolled = $enrollment_result['count'] > 0;
    
    // ============================================
    // 3. GET ENROLLED COURSES WITH DETAILS
    // ============================================
    $courses = [];
    if ($is_enrolled) {
        $course_query = "
            SELECT 
                c.id,
                c.title,
                c.description,
                u.name as teacher_name,
                (SELECT COUNT(*) FROM quizzes WHERE course_id = c.id) as quiz_count
            FROM courses c
            JOIN course_enrollments ce ON c.id = ce.course_id
            JOIN users u ON c.teacher_id = u.id
            WHERE ce.student_id = :user_id
            ORDER BY ce.enrolled_at DESC
        ";
        $course_stmt = $db->prepare($course_query);
        $course_stmt->bindParam(":user_id", $user['id']);
        $course_stmt->execute();
        $courses = $course_stmt->fetchAll(PDO::FETCH_ASSOC);
        
        // Convert quiz_count to int
        foreach ($courses as &$course) {
            $course['id'] = (int)$course['id'];
            $course['quiz_count'] = (int)$course['quiz_count'];
        }
    }
    
    // ============================================
    // 4. GET ASSIGNMENTS (TUGAS)
    // ============================================
    $assignments = [];
    if ($is_enrolled) {
        $assignment_query = "
            SELECT 
                a.id,
                a.title,
                a.description,
                a.due_date,
                c.title as course_title,
                u.name as teacher_name,
                CASE 
                    WHEN a.due_date < NOW() THEN 'overdue'
                    WHEN DATE(a.due_date) = CURDATE() THEN 'due_today'
                    ELSE 'upcoming'
                END as assignment_status
            FROM assignments a
            JOIN courses c ON a.course_id = c.id
            JOIN course_enrollments ce ON c.id = ce.course_id
            JOIN users u ON c.teacher_id = u.id
            WHERE ce.student_id = :user_id
            ORDER BY a.due_date ASC
            LIMIT 10
        ";
        $assignment_stmt = $db->prepare($assignment_query);
        $assignment_stmt->bindParam(":user_id", $user['id']);
        $assignment_stmt->execute();
        $assignments = $assignment_stmt->fetchAll(PDO::FETCH_ASSOC);
        
        foreach ($assignments as &$assignment) {
            $assignment['id'] = (int)$assignment['id'];
        }
    }
    
    // ============================================
    // 5. BUILD CALENDAR DEADLINES
    // ============================================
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
    
    // ============================================
    // 6. GET NOTIFICATIONS
    // ============================================
    $notifications = [];
    if ($is_enrolled) {
        $notif_query = "
            SELECT 
                id,
                type,
                title,
                message,
                is_read,
                CASE 
                    WHEN created_at >= DATE_SUB(NOW(), INTERVAL 1 HOUR) THEN CONCAT(TIMESTAMPDIFF(MINUTE, created_at, NOW()), ' min ago')
                    WHEN created_at >= DATE_SUB(NOW(), INTERVAL 24 HOUR) THEN CONCAT(TIMESTAMPDIFF(HOUR, created_at, NOW()), ' hours ago')
                    ELSE DATE_FORMAT(created_at, '%a, %e %b %Y')
                END as time_display
            FROM notifications
            WHERE user_id = :user_id
            ORDER BY created_at DESC
            LIMIT 10
        ";
        $notif_stmt = $db->prepare($notif_query);
        $notif_stmt->bindParam(":user_id", $user['id']);
        $notif_stmt->execute();
        $notifications = $notif_stmt->fetchAll(PDO::FETCH_ASSOC);
        
        foreach ($notifications as &$notif) {
            $notif['id'] = (int)$notif['id'];
            $notif['is_read'] = (bool)$notif['is_read'];
        }
    }
    
    // ============================================
    // 7. SEND COMPLETE RESPONSE
    // ============================================
    sendSuccess([
        'student' => $student_data,
        'is_enrolled' => $is_enrolled,
        'courses' => $courses,
        'assignments' => $assignments,
        'calendar_deadlines' => (object)$calendar_deadlines, // Convert to object for JSON
        'notifications' => $notifications
    ], "Dashboard data retrieved successfully");
    
} catch(Exception $e) {
    sendError("Failed to load dashboard: " . $e->getMessage(), 500);
}
?>
