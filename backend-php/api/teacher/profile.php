<?php
/**
 * Teacher Profile API
 * GET: Get teacher profile data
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
    
    // Get teacher profile
    $stmt = $pdo->prepare("
        SELECT 
            u.id,
            u.name,
            u.email,
            u.phone,
            u.role,
            t.institution,
            t.subject,
            u.created_at
        FROM users u
        LEFT JOIN teachers t ON u.id = t.user_id
        WHERE u.id = ? AND u.role = 'teacher'
    ");
    $stmt->execute([$user_id]);
    $profile = $stmt->fetch(PDO::FETCH_ASSOC);
    
    if (!$profile) {
        http_response_code(404);
        echo json_encode([
            'success' => false,
            'message' => 'Profile tidak ditemukan'
        ]);
        exit();
    }
    
    // Success response
    echo json_encode([
        'success' => true,
        'data' => [
            'name' => $profile['name'],
            'email' => $profile['email'],
            'phone' => $profile['phone'] ?? '',
            'role' => $profile['role'],
            'institution' => $profile['institution'] ?? '',
            'subject' => $profile['subject'] ?? ''
        ],
        'message' => 'Profile berhasil diambil'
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
