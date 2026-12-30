<?php

return [
    'host'      => $_ENV['PROD_DB_HOST'],
    'port'      => (int) $_ENV['PROD_DB_PORT'],
    'database'  => $_ENV['PROD_DB_NAME'],
    'username'  => $_ENV['PROD_DB_USER'],
    'password'  => $_ENV['PROD_DB_PASSWORD'],
    'log_level' => $_ENV['PROD_LOG_LEVEL']
];