<?php

return [
    'host'      => $_ENV['STAGING_DB_HOST'],
    'port'      => (int) $_ENV['STAGING_DB_PORT'],
    'database'  => $_ENV['STAGING_DB_NAME'],
    'username'  => $_ENV['STAGING_DB_USER'],
    'password'  => $_ENV['STAGING_DB_PASSWORD'],
    'log_level' => $_ENV['STAGING_LOG_LEVEL']
];