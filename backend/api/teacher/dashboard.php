<?php
/**
 * Teacher Dashboard API
 * Method: GET
 * Headers: Authorization: Bearer {token}
 * 
 * Returns:
 * - total_students: Jumlah total siswa yang mengikuti course guru ini
 * - active_courses: Jumlah course aktif yang dibuat guru
 * - assignments: Jumlah assignment/tugas yang dibuat guru
 * - recent_activities: Activity terbaru dari siswa (submit assignment, complete quiz)
 * - courses: Daftar course yang dibuat guru dengan progress siswa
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
    
    // Get total students (hanya siswa yang mengikuti course guru ini)
    $students_query = "SELECT COUNT(DISTINCT ce.student_id) as total 
                      FROM course_enrollments ce
                      JOIN courses c ON ce.course_id = c.id
                      WHERE c.teacher_id = :teacher_id";
    $students_stmt = $db->prepare($students_query);
    $students_stmt->bindParam(":teacher_id", $user['id']);
    $students_stmt->execute();
    $students_data = $students_stmt->fetch(PDO::FETCH_ASSOC);
    
    // Get active courses count
    $courses_query = "SELECT COUNT(*) as total FROM courses WHERE teacher_id = :teacher_id AND is_active = 1";
    $courses_stmt = $db->prepare($courses_query);
    $courses_stmt->bindParam(":teacher_id", $user['id']);
    $courses_stmt->execute();
    $courses_data = $courses_stmt->fetch(PDO::FETCH_ASSOC);
    
    // Get assignments count
    $assignments_query = "SELECT COUNT(*) as total FROM assignments WHERE teacher_id = :teacher_id";
    $assignments_stmt = $db->prepare($assignments_query);
    $assignments_stmt->bindParam(":teacher_id", $user['id']);
    $assignments_stmt->execute();
    $assignments_data = $assignments_stmt->fetch(PDO::FETCH_ASSOC);
    
    // Get recent activities (submitted assignments and completed quizzes)
    $activities_query = "
        (SELECT 
            u.id as student_id,
            u.name as student_name, 
            'submitted assignment' as action,
            c.title as course_title,
            asub.submitted_at as activity_time
        FROM assignment_submissions asub
        JOIN users u ON asub.student_id = u.id
        JOIN assignments a ON asub.assignment_id = a.id
        JOIN courses c ON a.course_id = c.id
        WHERE a.teacher_id = :teacher_id1
        ORDER BY asub.submitted_at DESC
        LIMIT 10)
        UNION
        (SELECT 
            u.id as student_id,
            u.name as student_name,
            'completed quiz' as action,
            c.title as course_title,
            qa.completed_at as activity_time
        FROM quiz_attempts qa
        JOIN users u ON qa.student_id = u.id
        JOIN quizzes q ON qa.quiz_id = q.id
        JOIN courses c ON q.course_id = c.id
        WHERE q.teacher_id = :teacher_id2
        ORDER BY qa.completed_at DESC
        LIMIT 10)
        ORDER BY activity_time DESC
        LIMIT 5";
    
    $activities_stmt = $db->prepare($activities_query);
    $activities_stmt->bindParam(":teacher_id1", $user['id']);
    $activities_stmt->bindParam(":teacher_id2", $user['id']);
    $activities_stmt->execute();
    $activities = $activities_stmt->fetchAll(PDO::FETCH_ASSOC);
    
    // Format activities
    $recent_activities = [];
    foreach ($activities as $activity) {
        $recent_activities[] = [
            'id' => $activity['student_id'],
            'student_name' => $activity['student_name'],
            'action' => $activity['action'],
            'course_title' => $activity['course_title'],
            'time_ago' => timeAgo($activity['activity_time'])
        ];
    }
    
    // Get courses with student progress
    $courses_list_query = "
        SELECT 
            c.id,
            c.title,
            c.subject,
            COUNT(DISTINCT ce.student_id) as total_students,
            COUNT(DISTINCT CASE WHEN cp.completion_percentage >= 100 THEN ce.student_id END) as completed_students,
            COALESCE(AVG(cr.rating), 0) as rating
        FROM courses c
        LEFT JOIN course_enrollments ce ON c.id = ce.course_id
        LEFT JOIN course_progress cp ON c.id = cp.course_id AND ce.student_id = cp.student_id
        LEFT JOIN course_reviews cr ON c.id = cr.course_id
        WHERE c.teacher_id = :teacher_id
        GROUP BY c.id
        ORDER BY c.created_at DESC
        LIMIT 10";
    
    $courses_list_stmt = $db->prepare($courses_list_query);
    $courses_list_stmt->bindParam(":teacher_id", $user['id']);
    $courses_list_stmt->execute();
    $courses = $courses_list_stmt->fetchAll(PDO::FETCH_ASSOC);
    
    // Format courses
    $courses_list = [];
    foreach ($courses as $course) {
        $courses_list[] = [
            'id' => (int)$course['id'],
            'title' => $course['title'],
            'subject' => $course['subject'] ?? 'General',
            'total_students' => (int)$course['total_students'],
            'completed_students' => (int)$course['completed_students'],
            'rating' => round((float)$course['rating'], 1)
        ];
    }
    
    sendSuccess([
        "total_students" => (int)($students_data['total'] ?? 0),
        "active_courses" => (int)($courses_data['total'] ?? 0),
        "assignments" => (int)($assignments_data['total'] ?? 0),
        "recent_activities" => $recent_activities,
        "courses" => $courses_list
    ], "Dashboard data retrieved successfully");
    
} catch(Exception $e) {
    sendError("Failed to load dashboard: " . $e->getMessage(), 500);
}

function timeAgo($datetime) {
    if (!$datetime) return '';
    
    $timestamp = strtotime($datetime);
    $diff = time() - $timestamp;
    
    if ($diff < 60) return $diff . " seconds ago";
    if ($diff < 3600) return floor($diff / 60) . " hours ago";
    if ($diff < 86400) return floor($diff / 3600) . " hours ago";
    return floor($diff / 86400) . " days ago";
}
?>
