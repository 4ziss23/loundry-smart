CREATE DATABASE IF NOT EXISTS laundry_smart CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE laundry_smart;
SET FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS notifications, laundry_status, payments, order_details, orders, services, customers, settings, users;
SET FOREIGN_KEY_CHECKS=1;
CREATE TABLE users (
 id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY, name VARCHAR(120) NOT NULL, email VARCHAR(160) NOT NULL UNIQUE,
 phone VARCHAR(30) NULL, password VARCHAR(255) NOT NULL, role ENUM('admin','kasir','petugas','customer') NOT NULL DEFAULT 'customer',
 is_active TINYINT(1) NOT NULL DEFAULT 1, created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, updated_at TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
 INDEX idx_users_role(role)
) ENGINE=InnoDB;
CREATE TABLE customers (
 id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY, user_id BIGINT UNSIGNED NULL UNIQUE, name VARCHAR(120) NOT NULL,
 phone VARCHAR(30) NOT NULL, email VARCHAR(160) NULL, address TEXT NULL, created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
 CONSTRAINT fk_customers_user FOREIGN KEY(user_id) REFERENCES users(id) ON DELETE SET NULL, INDEX idx_customer_phone(phone)
) ENGINE=InnoDB;
CREATE TABLE services (
 id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY, name VARCHAR(80) NOT NULL, price_per_kg DECIMAL(12,2) NOT NULL,
 estimated_hours SMALLINT UNSIGNED NOT NULL DEFAULT 48, description VARCHAR(255) NULL, is_active TINYINT(1) NOT NULL DEFAULT 1,
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;
CREATE TABLE orders (
 id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY, order_code VARCHAR(40) NOT NULL UNIQUE, customer_id BIGINT UNSIGNED NOT NULL,
 created_by BIGINT UNSIGNED NULL, service_id BIGINT UNSIGNED NOT NULL, order_type ENUM('online','outlet') NOT NULL DEFAULT 'online',
 estimated_weight DECIMAL(8,2) NOT NULL DEFAULT 1, actual_weight DECIMAL(8,2) NULL, price_per_kg DECIMAL(12,2) NOT NULL,
 discount DECIMAL(12,2) NOT NULL DEFAULT 0, total_price DECIMAL(12,2) NOT NULL DEFAULT 0,
 status ENUM('Menunggu Konfirmasi','Menunggu Pembayaran','Menunggu Diproses','Sedang Dicuci','Sedang Dikeringkan','Sedang Disetrika','Sedang Dikemas','Selesai','Sudah Diambil','Dibatalkan') NOT NULL DEFAULT 'Menunggu Konfirmasi',
 payment_status ENUM('Belum Dibayar','DP','Lunas','Dikembalikan') NOT NULL DEFAULT 'Belum Dibayar', payment_method ENUM('Cash','Transfer bank') NULL,
 handover_date DATE NULL, estimated_finish DATETIME NULL, notes TEXT NULL, created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
 updated_at TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
 CONSTRAINT fk_order_customer FOREIGN KEY(customer_id) REFERENCES customers(id), CONSTRAINT fk_order_creator FOREIGN KEY(created_by) REFERENCES users(id) ON DELETE SET NULL,
 CONSTRAINT fk_order_service FOREIGN KEY(service_id) REFERENCES services(id), INDEX idx_order_status(status), INDEX idx_order_created(created_at), INDEX idx_order_customer(customer_id)
) ENGINE=InnoDB;
CREATE TABLE order_details (
 id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY, order_id BIGINT UNSIGNED NOT NULL, service_id BIGINT UNSIGNED NOT NULL,
 weight DECIMAL(8,2) NOT NULL, price_per_kg DECIMAL(12,2) NOT NULL, subtotal DECIMAL(12,2) NOT NULL,
 CONSTRAINT fk_detail_order FOREIGN KEY(order_id) REFERENCES orders(id) ON DELETE CASCADE, CONSTRAINT fk_detail_service FOREIGN KEY(service_id) REFERENCES services(id)
) ENGINE=InnoDB;
CREATE TABLE payments (
 id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY, order_id BIGINT UNSIGNED NOT NULL, method ENUM('Cash','Transfer bank') NOT NULL,
 amount DECIMAL(12,2) NOT NULL, status ENUM('Menunggu Konfirmasi','Dikonfirmasi','Ditolak') NOT NULL DEFAULT 'Menunggu Konfirmasi',
 proof_file VARCHAR(255) NULL, confirmed_by BIGINT UNSIGNED NULL, paid_at DATETIME NULL, created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
 CONSTRAINT fk_payment_order FOREIGN KEY(order_id) REFERENCES orders(id) ON DELETE CASCADE, CONSTRAINT fk_payment_confirmer FOREIGN KEY(confirmed_by) REFERENCES users(id) ON DELETE SET NULL, INDEX idx_payment_status(status)
) ENGINE=InnoDB;
CREATE TABLE laundry_status (
 id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY, order_id BIGINT UNSIGNED NOT NULL, status VARCHAR(60) NOT NULL,
 changed_by BIGINT UNSIGNED NULL, note VARCHAR(255) NULL, changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
 CONSTRAINT fk_status_order FOREIGN KEY(order_id) REFERENCES orders(id) ON DELETE CASCADE, CONSTRAINT fk_status_user FOREIGN KEY(changed_by) REFERENCES users(id) ON DELETE SET NULL, INDEX idx_status_order(order_id,changed_at)
) ENGINE=InnoDB;
CREATE TABLE notifications (
 id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY, user_id BIGINT UNSIGNED NOT NULL, title VARCHAR(120) NOT NULL,
 message TEXT NOT NULL, link VARCHAR(255) NULL, is_read TINYINT(1) NOT NULL DEFAULT 0, created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
 CONSTRAINT fk_notification_user FOREIGN KEY(user_id) REFERENCES users(id) ON DELETE CASCADE, INDEX idx_notification_user(user_id,is_read)
) ENGINE=InnoDB;
CREATE TABLE settings (
 id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY, setting_key VARCHAR(100) NOT NULL UNIQUE, setting_value TEXT NULL
) ENGINE=InnoDB;
INSERT INTO services(name,price_per_kg,estimated_hours,description) VALUES
('Reguler',5000,48,'Layanan reguler dengan estimasi dua hari.'),('Express',8000,24,'Layanan cepat dengan estimasi satu hari.'),('Kilat',12000,12,'Layanan prioritas sesuai antrean outlet.');
INSERT INTO settings(setting_key,setting_value) VALUES
('laundry_name','Laundry Smart'),('laundry_address','Alamat laundry Anda'),('laundry_phone','08xxxxxxxxxx'),('allow_discount','1'),('max_discount','20');
-- Password seluruh akun demo: password
INSERT INTO users(name,email,phone,password,role) VALUES
('Administrator','admin@laundry.test','081234567890','$2y$12$DqK7Zc0PQ9nrX3o1IFK67ef4nivTshROfahH5mTmZVFhBbm5kAMTi','admin'),
('Kasir Demo','kasir@laundry.test','081234567891','$2y$12$DqK7Zc0PQ9nrX3o1IFK67ef4nivTshROfahH5mTmZVFhBbm5kAMTi','kasir'),
('Petugas Demo','petugas@laundry.test','081234567892','$2y$12$DqK7Zc0PQ9nrX3o1IFK67ef4nivTshROfahH5mTmZVFhBbm5kAMTi','petugas'),
('Customer Demo','customer@laundry.test','081234567893','$2y$12$DqK7Zc0PQ9nrX3o1IFK67ef4nivTshROfahH5mTmZVFhBbm5kAMTi','customer');
INSERT INTO customers(user_id,name,phone,email) SELECT id,name,phone,email FROM users WHERE email='customer@laundry.test';
