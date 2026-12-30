-- Akun development
CREATE USER 'apotek_dev_app'@'localhost'
IDENTIFIED BY RANDOM PASSWORD;

-- Akun staging
CREATE USER 'apotek_staging_app'@'localhost'
IDENTIFIED BY RANDOM PASSWORD;

-- Akun production
CREATE USER 'apotek_prod_app'@'localhost'
IDENTIFIED BY RANDOM PASSWORD;


-- Hak akses development
GRANT SELECT, INSERT, UPDATE, DELETE
ON apotek_dev.*
TO 'apotek_dev_app'@'localhost';

-- Hak akses staging
GRANT SELECT, INSERT, UPDATE, DELETE
ON apotek_staging.*
TO 'apotek_staging_app'@'localhost';

-- Hak akses production
GRANT SELECT, INSERT, UPDATE, DELETE
ON apotek_prod.*
TO 'apotek_prod_app'@'localhost';