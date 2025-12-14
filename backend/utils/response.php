<?php
/**
 * Response Helper Functions
 */

function sendResponse($status, $data = [], $message = "") {
    http_response_code($status);
    echo json_encode([
        "success" => $status >= 200 && $status < 300,
        "message" => $message,
        "data" => $data
    ]);
    exit();
}

function sendSuccess($data = [], $message = "Success", $status = 200) {
    sendResponse($status, $data, $message);
}

function sendError($message = "Error", $status = 400) {
    sendResponse($status, [], $message);
}

function validateRequired($fields, $data) {
    foreach ($fields as $field) {
        if (!isset($data->$field) || empty($data->$field)) {
            sendError("Field '$field' is required", 400);
        }
    }
}

function getAuthToken() {
    $headers = getallheaders();
    
    if (isset($headers['Authorization'])) {
        $auth = $headers['Authorization'];
        return str_replace('Bearer ', '', $auth);
    }
    
    if (isset($headers['authorization'])) {
        $auth = $headers['authorization'];
        return str_replace('Bearer ', '', $auth);
    }
    
    return null;
}
?>
