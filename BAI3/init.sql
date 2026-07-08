CREATE DATABASE IF NOT EXISTS `ecommerce_db` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `ecommerce_db`;

CREATE TABLE IF NOT EXISTS `shipments` (
    `id` INT AUTO_INCREMENT PRIMARY KEY,
    `tracking_code` VARCHAR(50) NOT NULL UNIQUE,
    `receiver_name` VARCHAR(100) NOT NULL,
    `delivery_address` VARCHAR(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `shipments` (`tracking_code`, `receiver_name`, `delivery_address`) 
VALUES 
('SPM001', 'Nguyen Van A', 'Ha Noi'),
('SPM002', 'Tran Thi B', 'Da Nang'),
('SPM003', 'Le Van C', 'TP Ho Chi Minh')
ON DUPLICATE KEY UPDATE `id`=`id`;