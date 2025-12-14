<?php
header('Access-Control-Allow-Origin: *');
header('Access-Control-Allow-Methods: GET, OPTIONS');
header('Access-Control-Allow-Headers: Content-Type, Authorization');
header('Content-Type: application/json');

if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    http_response_code(200);
    exit();
}

// Simple check without auth - for debugging
try {
    require_once '../../config/database.php';
    
    $database = new Database();
    $db = $database->getConnection();
    
    // Check if notifications table exists
    $check_table = $db->query("SHOW TABLES LIKE 'notifications'");
    $table_exists = $check_table->rowCount() > 0;
    
    if (!$table_exists) {
        echo json_encode([
            'success' => false,
            'error' => 'Table notifications does not exist',
            'fix' => 'Import backend/database/IMPORT_NOTIFICATIONS_ONLY.sql',
            'instructions' => 'Open phpMyAdmin → queez_learning → Import → Choose file → Go'
        ]);
        exit();
    }
    
    // Check if there are notifications
    $count_query = $db->query("SELECT COUNT(*) as total FROM notifications WHERE teacher_id = 2");
    $count_result = $count_query->fetch(PDO::FETCH_ASSOC);
    $total = $count_result['total'];
    
    if ($total == 0) {
        echo json_encode([
            'success' => false,
            'error' => 'No notifications found for teacher_id = 2',
            'fix' => 'Import backend/database/IMPORT_NOTIFICATIONS_ONLY.sql',
            'current_count' => 0,
            'expected_count' => 12
        ]);
        exit();
    }
    
    // Check unread count
    $unread_query = $db->query("SELECT COUNT(*) as unread FROM notifications WHERE teacher_id = 2 AND is_read = 0");
    $unread_result = $unread_query->fetch(PDO::FETCH_ASSOC);
    $unread = $unread_result['unread'];
    
    // Get sample notification
    $sample_query = $db->query("SELECT * FROM notifications WHERE teacher_id = 2 ORDER BY created_at DESC LIMIT 1");
    $sample = $sample_query->fetch(PDO::FETCH_ASSOC);
    
    echo json_encode([
        'success' => true,
        'message' => 'Database is ready! Notifications table exists and has data.',
        'stats' => [
            'total_notifications' => (int)$total,
            'unread_count' => (int)$unread,
            'read_count' => (int)($total - $unread)
        ],
        'sample_notification' => [
            'id' => $sample['id'],
            'title' => $sample['title'],
            'message' => $sample['message'],
            'created_at' => $sample['created_at']
        ],
        'status' => 'READY TO USE!'
    ]);
    
} catch (PDOException $e) {
    echo json_encode([
        'success' => false,
        'error' => 'Database connection error',
        'message' => $e->getMessage(),
        'fix' => 'Check if MySQL is running in XAMPP'
    ]);
} catch (Exception $e) {
    echo json_encode([
        'success' => false,
        'error' => 'Unknown error',
        'message' => $e->getMessage()
    ]);
}
