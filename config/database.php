<?php
// Sesuaikan kredensial database saat instalasi.
$host = 'localhost';
$db   = 'laundry_smart';
$user = 'root';
$pass = '';
$charset = 'utf8mb4';
$dsn = "mysql:host={$host};dbname={$db};charset={$charset}";
$options = [PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION, PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC, PDO::ATTR_EMULATE_PREPARES => false];
try { $pdo = new PDO($dsn, $user, $pass, $options); }
catch (PDOException $e) { error_log($e->getMessage()); http_response_code(500); exit('Koneksi database gagal. Periksa config/database.php dan pastikan database sudah diimpor.'); }
