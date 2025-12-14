<?php
/**
 * Teacher Recent Activities API
 * GET: Get recent student activities (quiz submissions, etc.)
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
    
    // Get recent activities - quiz submissions
    $stmt = $pdo->prepare("
        SELECT 
            u.name as student_name,
            q.title as quiz_title,
            qs.score,
            qs.completed_at,
            TIMESTAMPDIFF(HOUR, qs.completed_at, NOW()) as hours_ago,
            TIMESTAMPDIFF(MINUTE, qs.completed_at, NOW()) as minutes_ago
        FROM quiz_submissions qs
        JOIN users u ON qs.student_id = u.id
        JOIN quizzes q ON qs.quiz_id = q.id
        WHERE q.teacher_id = ?
        ORDER BY qs.completed_at DESC
        LIMIT 10
    ");
    $stmt->execute([$user_id]);
    $activities = $stmt->fetchAll(PDO::FETCH_ASSOC);
    
    // Format time ago
    foreach ($activities as &$activity) {
        $hours = (int)$activity['hours_ago'];
        $minutes = (int)$activity['minutes_ago'];
        
        if ($hours > 24) {
            $days = floor($hours / 24);
            $activity['time_ago'] = $days . ' hari yang lalu';
        } elseif ($hours > 0) {
            $activity['time_ago'] = $hours . ' jam yang lalu';
        } elseif ($minutes > 0) {
            $activity['time_ago'] = $minutes . ' menit yang lalu';
        } else {
            $activity['time_ago'] = 'Baru saja';
        }
        
        // Format action
        $activity['action'] = 'telah mengerjakan quiz';
        
        // Remove raw time fields
        unset($activity['hours_ago']);
        unset($activity['minutes_ago']);
    }
    
    // Success response
    echo json_encode([
        'success' => true,
        'data' => $activities,
        'message' => 'Recent activities retrieved successfully'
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
