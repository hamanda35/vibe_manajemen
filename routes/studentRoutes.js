const express = require('express');
const router = express.Router();
const { getAllStudents, getStudentById, createStudent, updateStudent, deleteStudent } = require('../controllers/studentController');
const { verifyToken, isAdmin } = require('../middleware/authMiddleware');

// Public read access (Opsional: bisa dibatasi juga)
// Disini saya set semua butuh login, tapi Admin Only untuk Create/Update/Delete sesuai best practice manajemen admin
router.get('/', verifyToken, getAllStudents);
router.get('/:id', verifyToken, getStudentById);

// Admin Only
router.post('/', verifyToken, isAdmin, createStudent);
router.put('/:id', verifyToken, isAdmin, updateStudent);
router.delete('/:id', verifyToken, isAdmin, deleteStudent);

module.exports = router;
