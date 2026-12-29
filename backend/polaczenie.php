<?php
header('Content-Type: application/json; charset=utf-8');
header("Access-Control-Allow-Origin: http://localhost:5173");
header("Access-Control-Allow-Headers: Content-Type");
header("Access-Control-Allow-Methods: GET, POST, OPTIONS");

if ($_SERVER["REQUEST_METHOD"] == "OPTIONS") {
    exit;
}

$db = mysqli_connect("localhost", "root", "", "budzet_domowy");
if (!$db) {
    http_response_code(500);
    exit;
}
?>