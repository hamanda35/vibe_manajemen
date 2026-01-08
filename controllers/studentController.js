const db = require('../config/db');

// Get All Students with Filtering & Search
exports.getAllStudents = async (req, res) => {
    try {
        const { search, province, regency } = req.query;
        let query = 'SELECT * FROM students WHERE 1=1';
        const params = [];

        if (search) {
            query += ' AND (full_name LIKE ? OR nim LIKE ?)';
            params.push(`%${search}%`, `%${search}%`);
        }

        if (province) {
            query += ' AND province = ?';
            params.push(province);
        }

        if (regency) {
            query += ' AND regency = ?';
            params.push(regency);
        }

        query += ' ORDER BY created_at DESC';

        const [students] = await db.query(query, params);
        res.json(students);
    } catch (error) {
        console.error(error);
        res.status(500).json({ message: 'Gagal mengambil data mahasiswa' });
    }
};

// Get Single Student
exports.getStudentById = async (req, res) => {
    try {
        const [student] = await db.query('SELECT * FROM students WHERE id = ?', [req.params.id]);
        if (student.length === 0) {
            return res.status(404).json({ message: 'Mahasiswa tidak ditemukan' });
        }
        res.json(student[0]);
    } catch (error) {
        res.status(500).json({ message: 'Server Error' });
    }
};

// Create Student
exports.createStudent = async (req, res) => {
    const { nim, full_name, email, phone, province, regency, district, address } = req.body;

    if (!nim || !full_name || !email) {
        return res.status(400).json({ message: 'NIM, Nama, dan Email wajib diisi!' });
    }

    try {
        const [existing] = await db.query('SELECT * FROM students WHERE nim = ? OR email = ?', [nim, email]);
        if (existing.length > 0) {
            return res.status(400).json({ message: 'NIM atau Email sudah terdaftar!' });
        }

        await db.query(
            'INSERT INTO students (nim, full_name, email, phone, province, regency, district, address) VALUES (?, ?, ?, ?, ?, ?, ?, ?)',
            [nim, full_name, email, phone, province, regency, district, address]
        );

        res.status(201).json({ message: 'Data mahasiswa berhasil ditambahkan!' });
    } catch (error) {
        console.error(error);
        res.status(500).json({ message: 'Gagal menambah mahasiswa' });
    }
};

// Update Student
exports.updateStudent = async (req, res) => {
    const { nim, full_name, email, phone, province, regency, district, address } = req.body;
    const { id } = req.params;

    try {
        await db.query(
            'UPDATE students SET nim=?, full_name=?, email=?, phone=?, province=?, regency=?, district=?, address=? WHERE id=?',
            [nim, full_name, email, phone, province, regency, district, address, id]
        );
        res.json({ message: 'Data mahasiswa berhasil diperbarui!' });
    } catch (error) {
        console.error(error);
        res.status(500).json({ message: 'Gagal update mahasiswa' });
    }
};

// Delete Student
exports.deleteStudent = async (req, res) => {
    try {
        await db.query('DELETE FROM students WHERE id = ?', [req.params.id]);
        res.json({ message: 'Data mahasiswa berhasil dihapus!' });
    } catch (error) {
        res.status(500).json({ message: 'Gagal menghapus mahasiswa' });
    }
};
