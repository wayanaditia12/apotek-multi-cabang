<?php

require_once __DIR__ . '/environment.php';

mysqli_report(MYSQLI_REPORT_ERROR | MYSQLI_REPORT_STRICT);

if (!isset($config['password']) || $config['password'] === '') {
    exit('Password database belum dikonfigurasi.');
}

try {
    $koneksi = mysqli_connect(
        $config['host'],
        $config['username'],
        $config['password'],
        $config['database'],
        $config['port']
    );

    mysqli_set_charset($koneksi, 'utf8mb4');

} catch (mysqli_sql_exception $error) {

    error_log('Database connection error: ' . $error->getCode());

    http_response_code(500);

    exit('Koneksi database gagal.');
}