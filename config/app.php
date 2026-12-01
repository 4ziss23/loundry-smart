<?php
define('APP_NAME', 'LAUNDRY SMART SYSTEM');
define('BASE_URL', ''); // Kosongkan untuk instalasi di root domain/subfolder otomatis.
date_default_timezone_set('Asia/Jakarta');
if (session_status() === PHP_SESSION_NONE) {
    $secure = (!empty($_SERVER['HTTPS']) && $_SERVER['HTTPS'] !== 'off');
    session_set_cookie_params(['httponly'=>true, 'secure'=>$secure, 'samesite'=>'Lax']);
    session_start();
}
