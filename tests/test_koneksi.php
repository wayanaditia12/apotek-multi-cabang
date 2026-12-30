<?php

if (PHP_SAPI !== 'cli') {
    http_response_code(404);
    exit;
}

require_once __DIR__ . '/../config/database.php';

$query = "SELECT DATABASE() AS nama_database,
                 VERSION() AS versi_mysql,
                 CURRENT_USER() AS akun_mysql";

$result = mysqli_query($koneksi, $query);

$data = mysqli_fetch_assoc($result);

echo "Koneksi database berhasil!" . PHP_EOL;
echo "Environment : " . $environment . PHP_EOL;
echo "Database    : " . $data['nama_database'] . PHP_EOL;
echo "MySQL       : " . $data['versi_mysql'] . PHP_EOL;
echo "User        : " . $data['akun_mysql'] . PHP_EOL;

mysqli_close($koneksi);