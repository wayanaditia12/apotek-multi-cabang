<?php

return [
    'host'      => $_ENV['DEV_DB_HOST'],
    'port'      => (int) $_ENV['DEV_DB_PORT'],
    'database'  => $_ENV['DEV_DB_NAME'],
    'username'  => $_ENV['DEV_DB_USER'],
    'password'  => $_ENV['DEV_DB_PASSWORD'],
    'log_level' => $_ENV['DEV_LOG_LEVEL']
];