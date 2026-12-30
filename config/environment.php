<?php

require_once __DIR__ . '/../vendor/autoload.php';

// Memuat isi file .env
$dotenv = Dotenv\Dotenv::createImmutable(dirname(__DIR__));
$dotenv->load();

// Mengambil environment aktif
$environment = $_ENV['APP_ENV'] ?? 'development';

// Daftar environment yang diperbolehkan
$allowedEnvironments = [
    'development',
    'staging',
    'production'
];

// Validasi environment
if (!in_array($environment, $allowedEnvironments, true)) {
    exit('Environment tidak valid.');
}

// Memuat konfigurasi sesuai environment
$config = require __DIR__ . '/' . $environment . '.php';