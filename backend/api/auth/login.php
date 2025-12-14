<?php
/**
 * Login API
 * Method: POST
 * Body: { "email": "", "password": "" }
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

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    sendError("Method not allowed", 405);
}

$database = new Database();
$db = $database->getConnection();

$data = json_decode(file_get_contents("php://input"));

// Validasi input
validateRequired(['email', 'password'], $data);

try {
    // Cari user berdasarkan email
    $query = "SELECT id, name, email, password, role FROM users WHERE email = :email LIMIT 1";
    $stmt = $db->prepare($query);
    $stmt->bindParam(":email", $data->email);
    $stmt->execute();

    if ($stmt->rowCount() == 0) {
        sendError("Email atau password salah", 401);
    }

    $user = $stmt->fetch(PDO::FETCH_ASSOC);
    
    // Verifikasi password
    if (!password_verify($data->password, $user['password'])) {
        sendError("Email atau password salah", 401);
    }
    
    // Generate token (simplified - gunakan JWT di production)
    $token = bin2hex(random_bytes(32));
    $expires_at = date('Y-m-d H:i:s', strtotime('+7 days'));
    
    // Simpan session ke database
    $session_query = "INSERT INTO user_sessions (user_id, token, expires_at) VALUES (:user_id, :token, :expires_at)";
    $session_stmt = $db->prepare($session_query);
    $session_stmt->bindParam(":user_id", $user['id']);
    $session_stmt->bindParam(":token", $token);
    $session_stmt->bindParam(":expires_at", $expires_at);
    $session_stmt->execute();
    
    // Response
    sendSuccess([
        "token" => $token,
        "user" => [
            "id" => $user['id'],
            "name" => $user['name'],
            "email" => $user['email'],
            "role" => $user['role']
        ]
    ], "Login berhasil");
    
} catch(Exception $e) {
    sendError("Login gagal: " . $e->getMessage(), 500);
}
?>
