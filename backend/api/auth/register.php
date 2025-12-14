<?php
/**
 * Register API
 * Method: POST
 * Body: { "name": "", "email": "", "password": "", "role": "student|teacher" }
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
validateRequired(['name', 'email', 'password', 'role'], $data);

// Validasi role
if (!in_array($data->role, ['student', 'teacher'])) {
    sendError("Role harus 'student' atau 'teacher'", 400);
}

// Validasi password length
if (strlen($data->password) < 6) {
    sendError("Password minimal 6 karakter", 400);
}

try {
    // Cek apakah email sudah terdaftar
    $check_query = "SELECT id FROM users WHERE email = :email LIMIT 1";
    $check_stmt = $db->prepare($check_query);
    $check_stmt->bindParam(":email", $data->email);
    $check_stmt->execute();
    
    if ($check_stmt->rowCount() > 0) {
        sendError("Email sudah terdaftar", 400);
    }
    
    // Hash password
    $hashed_password = password_hash($data->password, PASSWORD_DEFAULT);
    
    // Insert user
    $query = "INSERT INTO users (name, email, password, role) VALUES (:name, :email, :password, :role)";
    $stmt = $db->prepare($query);
    $stmt->bindParam(":name", $data->name);
    $stmt->bindParam(":email", $data->email);
    $stmt->bindParam(":password", $hashed_password);
    $stmt->bindParam(":role", $data->role);
    
    if (!$stmt->execute()) {
        sendError("Registrasi gagal", 500);
    }
    
    $user_id = $db->lastInsertId();
    
    // Jika role student, buat record di tabel students
    if ($data->role === 'student') {
        $student_query = "INSERT INTO students (user_id, total_points, level, leaderboard_position) VALUES (:user_id, 0, 1, 0)";
        $student_stmt = $db->prepare($student_query);
        $student_stmt->bindParam(":user_id", $user_id);
        $student_stmt->execute();
    }
    
    // Generate token untuk auto login
    $token = bin2hex(random_bytes(32));
    $expires_at = date('Y-m-d H:i:s', strtotime('+7 days'));
    
    // Simpan session
    $session_query = "INSERT INTO user_sessions (user_id, token, expires_at) VALUES (:user_id, :token, :expires_at)";
    $session_stmt = $db->prepare($session_query);
    $session_stmt->bindParam(":user_id", $user_id);
    $session_stmt->bindParam(":token", $token);
    $session_stmt->bindParam(":expires_at", $expires_at);
    $session_stmt->execute();
    
    // Response
    sendSuccess([
        "token" => $token,
        "user" => [
            "id" => $user_id,
            "name" => $data->name,
            "email" => $data->email,
            "role" => $data->role
        ]
    ], "Registrasi berhasil", 201);
    
} catch(Exception $e) {
    sendError("Registrasi gagal: " . $e->getMessage(), 500);
}
?>
