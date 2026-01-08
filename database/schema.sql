CREATE DATABASE IF NOT EXISTS vibe_db;
USE vibe_db;

-- Tabel Users (Admin & Mahasiswa)
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    role ENUM('admin', 'mahasiswa') DEFAULT 'mahasiswa',
    photo_profile VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Tabel Students (Data Mahasiswa Lebih Detail)
CREATE TABLE IF NOT EXISTS students (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT, -- Link ke tabel users jika perlu, atau berdiri sendiri tergantung spek
    nim VARCHAR(20) NOT NULL UNIQUE,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    phone VARCHAR(20),
    province VARCHAR(100),
    regency VARCHAR(100), -- Kabupaten
    district VARCHAR(100), -- Kecamatan
    address TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE SET NULL
);

-- Tabel Wilayah (Contoh Sederhana untuk Dropdown Berjenjang)
-- Dalam praktiknya sering menggunakan ref ID, tapi ini untuk simplifikasi sesuai request "Struktur Data"
CREATE TABLE IF NOT EXISTS locations_provinces (
    id CHAR(2) PRIMARY KEY,
    name VARCHAR(255) NOT NULL
);

CREATE TABLE IF NOT EXISTS locations_regencies (
    id CHAR(4) PRIMARY KEY,
    province_id CHAR(2),
    name VARCHAR(255) NOT NULL,
    FOREIGN KEY (province_id) REFERENCES locations_provinces(id)
);

CREATE TABLE IF NOT EXISTS locations_districts (
    id CHAR(7) PRIMARY KEY,
    regency_id CHAR(4),
    name VARCHAR(255) NOT NULL,
    FOREIGN KEY (regency_id) REFERENCES locations_regencies(id)
);

-- Seed Data Wilayah (Contoh: Jambi)
INSERT INTO locations_provinces (id, name) VALUES ('15', 'Jambi') ON DUPLICATE KEY UPDATE name=name;
INSERT INTO locations_regencies (id, province_id, name) VALUES ('1508', '15', 'Kab. Bungo') ON DUPLICATE KEY UPDATE name=name;
INSERT INTO locations_districts (id, regency_id, name) VALUES ('150805', '1508', 'Bathin III') ON DUPLICATE KEY UPDATE name=name;
