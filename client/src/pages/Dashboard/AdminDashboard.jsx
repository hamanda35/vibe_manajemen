import React, { useState, useEffect } from 'react';
import api from '../../api/axios';
import { useAuth } from '../../context/AuthContext';
import StudentForm from './StudentForm';

const AdminDashboard = () => {
    const { user, logout } = useAuth();
    const [students, setStudents] = useState([]);
    const [loading, setLoading] = useState(true);
    const [showForm, setShowForm] = useState(false);
    const [editStudent, setEditStudent] = useState(null);

    // Filter/Search State
    const [search, setSearch] = useState('');

    const fetchStudents = async () => {
        try {
            const res = await api.get(`/students?search=${search}`);
            setStudents(res.data);
        } catch (error) {
            console.error('Gagal mengambil data mahasiswa');
        } finally {
            setLoading(false);
        }
    };

    useEffect(() => {
        if (user) fetchStudents();
    }, [user, search]);

    const handleDelete = async (id) => {
        if (confirm('Yakin ingin menghapus data ini?')) {
            await api.delete(`/students/${id}`);
            fetchStudents();
        }
    };

    const handleEdit = (student) => {
        setEditStudent(student);
        setShowForm(true);
    };

    const handleFormSubmit = () => {
        setShowForm(false);
        setEditStudent(null);
        fetchStudents();
    };

    // Calculate Stats
    const totalStudents = students.length;
    const adminCount = 1; // Mockup, since we don't query users API yet
    const activeLocs = new Set(students.map(s => s.province)).size;

    return (
        <div style={{ backgroundColor: '#f9fafb', minHeight: '100vh' }}>
            {/* Navbar */}
            <nav className="navbar">
                <div className="navbar-brand">
                    Vibe Admin
                </div>
                <div className="d-flex align-items-center">
                    <div className="mr-3" style={{ textAlign: 'right' }}>
                        <div style={{ fontWeight: '600', color: '#111827' }}>{user?.name}</div>
                        <div style={{ fontSize: '0.8rem', color: '#6b7280' }}>{user?.role === 'admin' ? 'Administrator' : 'Mahasiswa'}</div>
                    </div>
                    <button onClick={logout} className="btn btn-danger btn-sm">Sign Out</button>
                </div>
            </nav>

            <div className="main-content">
                {/* Header Section */}
                <div className="d-flex justify-content-between align-items-center mb-4">
                    <div>
                        <h1 style={{ fontSize: '1.8rem', fontWeight: '700', color: '#111827', margin: 0 }}>Dashboard</h1>
                        <p style={{ color: '#6b7280', marginTop: '0.25rem' }}>Overview sistem dan manajemen data mahasiswa.</p>
                    </div>
                    {user?.role === 'admin' && (
                        <button className="btn btn-primary" onClick={() => { setEditStudent(null); setShowForm(true); }}>
                            <span style={{ fontSize: '1.2rem', lineHeight: '1' }}>+</span> Tambah Mahasiswa
                        </button>
                    )}
                </div>

                {/* Stats Grid */}
                {user?.role === 'admin' && (
                    <div className="stats-grid">
                        <div className="stat-card">
                            <div className="stat-value">{totalStudents}</div>
                            <div className="stat-label">Total Mahasiswa</div>
                        </div>
                        <div className="stat-card">
                            <div className="stat-value">{activeLocs}</div>
                            <div className="stat-label">Provinsi Terdaftar</div>
                        </div>
                        <div className="stat-card">
                            <div className="stat-value">{adminCount}</div>
                            <div className="stat-label">Admin Aktif</div>
                        </div>
                    </div>
                )}

                {/* Form Modal (Simple Inline Implementation for now) */}
                {showForm && (
                    <div className="card" style={{ borderLeft: '4px solid var(--primary-color)' }}>
                        <div className="card-header">
                            <h3>{editStudent ? 'Edit Mahasiswa' : 'Tambah Mahasiswa Baru'}</h3>
                        </div>
                        <div className="card-body">
                            <StudentForm
                                studentToEdit={editStudent}
                                onSuccess={handleFormSubmit}
                                onCancel={() => setShowForm(false)}
                            />
                        </div>
                    </div>
                )}

                {/* Data Table Section */}
                <div className="card">
                    <div className="card-header">
                        <h3>Daftar Mahasiswa</h3>
                        <input
                            type="text"
                            className="form-control"
                            placeholder="Cari nama atau NIM..."
                            value={search}
                            onChange={(e) => setSearch(e.target.value)}
                            style={{ maxWidth: '300px' }}
                        />
                    </div>

                    {loading ? (
                        <div className="card-body text-center text-muted">Memuat data...</div>
                    ) : (
                        <div className="table-container">
                            <table className="custom-table">
                                <thead>
                                    <tr>
                                        <th>NIM</th>
                                        <th>Nama Lengkap</th>
                                        <th>Email</th>
                                        <th>Lokasi</th>
                                        {user?.role === 'admin' && <th>Aksi</th>}
                                    </tr>
                                </thead>
                                <tbody>
                                    {students.map(student => (
                                        <tr key={student.id}>
                                            <td style={{ fontWeight: '600' }}>#{student.nim}</td>
                                            <td>
                                                <div style={{ fontWeight: '500' }}>{student.full_name}</div>
                                                <div style={{ fontSize: '0.85rem', color: '#6b7280' }}>{student.phone}</div>
                                            </td>
                                            <td>{student.email}</td>
                                            <td>
                                                <span className="badge">{student.regency}</span>, {student.province}
                                            </td>
                                            {user?.role === 'admin' && (
                                                <td>
                                                    <div className="d-flex gap-2">
                                                        <button onClick={() => handleEdit(student)} className="btn btn-warning btn-sm">Edit</button>
                                                        <button onClick={() => handleDelete(student.id)} className="btn btn-danger btn-sm">Hapus</button>
                                                    </div>
                                                </td>
                                            )}
                                        </tr>
                                    ))}
                                    {students.length === 0 && (
                                        <tr>
                                            <td colSpan="5" style={{ textAlign: 'center', padding: '2rem', color: '#6b7280' }}>
                                                Tidak ada data mahasiswa ditemukan.
                                            </td>
                                        </tr>
                                    )}
                                </tbody>
                            </table>
                        </div>
                    )}
                </div>
            </div>
        </div>
    );
};

export default AdminDashboard;
