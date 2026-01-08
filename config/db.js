require('dotenv').config();
const mysql = require('mysql2/promise');

// Buat pool koneksi agar lebih efisien
const pool = mysql.createPool({
    host: process.env.DB_HOST || 'localhost',
    user: process.env.DB_USER || 'root',
    password: process.env.DB_PASSWORD || '',
    database: process.env.DB_NAME || 'vibe_db',
    waitForConnections: true,
    connectionLimit: 10,
    queueLimit: 0
});

// Cek koneksi saat inisialisasi
(async () => {
    try {
        const connection = await pool.getConnection();
        console.log('✅ Berhasil terhubung ke database MySQL!');
        connection.release();
    } catch (error) {
        console.error('❌ Gagal terhubung ke database:', error.message);
    }
})();

module.exports = pool;
