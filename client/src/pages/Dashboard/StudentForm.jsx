import React, { useState, useEffect } from 'react';
import api from '../../api/axios';

const StudentForm = ({ studentToEdit, onSuccess, onCancel }) => {
    const [formData, setFormData] = useState({
        nim: '',
        full_name: '',
        email: '',
        phone: '',
        province: '',
        regency: '',
        district: '',
        address: ''
    });

    const [provinces, setProvinces] = useState([]);
    const [regencies, setRegencies] = useState([]);
    const [districts, setDistricts] = useState([]);

    useEffect(() => {
        api.get('/locations/provinces').then(res => setProvinces(res.data));

        if (studentToEdit) {
            setFormData({
                nim: studentToEdit.nim,
                full_name: studentToEdit.full_name,
                email: studentToEdit.email,
                phone: studentToEdit.phone,
                province: studentToEdit.province,
                regency: studentToEdit.regency,
                district: studentToEdit.district,
                address: studentToEdit.address
            });
        }
    }, [studentToEdit]);

    const handleProvinceChange = async (e) => {
        const provId = e.target.value;
        const provName = e.target.options[e.target.selectedIndex].text;

        setFormData({ ...formData, province: provName, regency: '', district: '' });
        setRegencies([]);
        setDistricts([]);

        if (provId) {
            const res = await api.get(`/locations/regencies?province_id=${provId}`);
            setRegencies(res.data);
        }
    };

    const handleRegencyChange = async (e) => {
        const regId = e.target.value;
        const regName = e.target.options[e.target.selectedIndex].text;

        setFormData({ ...formData, regency: regName, district: '' });
        setDistricts([]);

        if (regId) {
            const res = await api.get(`/locations/districts?regency_id=${regId}`);
            setDistricts(res.data);
        }
    };

    const handleDistrictChange = (e) => {
        const distName = e.target.options[e.target.selectedIndex].text;
        setFormData({ ...formData, district: distName });
    };

    const handleSubmit = async (e) => {
        e.preventDefault();
        try {
            if (studentToEdit) {
                await api.put(`/students/${studentToEdit.id}`, formData);
            } else {
                await api.post('/students', formData);
            }
            onSuccess();
        } catch (error) {
            alert(error.response?.data?.message || 'Gagal menyimpan data');
        }
    };

    return (
        <form onSubmit={handleSubmit}>
            <div className="row">
                <div className="col form-group">
                    <label>NIM</label>
                    <input required className="form-control" value={formData.nim} onChange={e => setFormData({ ...formData, nim: e.target.value })} placeholder="Contoh: 12345678" />
                </div>
                <div className="col form-group">
                    <label>Nama Lengkap</label>
                    <input required className="form-control" value={formData.full_name} onChange={e => setFormData({ ...formData, full_name: e.target.value })} placeholder="Nama Lengkap" />
                </div>
            </div>

            <div className="form-group">
                <label>Email</label>
                <input required type="email" className="form-control" value={formData.email} onChange={e => setFormData({ ...formData, email: e.target.value })} placeholder="email@example.com" />
            </div>

            <div className="form-group">
                <label>No. HP</label>
                <input className="form-control" value={formData.phone} onChange={e => setFormData({ ...formData, phone: e.target.value })} placeholder="08123456789" />
            </div>

            <h5 className="mt-4 mb-2" style={{ color: '#4b5563', fontSize: '1.1rem' }}>Alamat Domisili</h5>
            <div className="row">
                <div className="col form-group">
                    <label>Provinsi</label>
                    <select className="form-control" onChange={handleProvinceChange} required={!studentToEdit}>
                        <option value="">Pilih Provinsi</option>
                        {provinces.map(p => (
                            <option key={p.id} value={p.id}>{p.name}</option>
                        ))}
                    </select>
                    {studentToEdit && <small className="text-muted">Current: {studentToEdit.province}</small>}
                </div>
                <div className="col form-group">
                    <label>Kabupaten/Kota</label>
                    <select className="form-control" onChange={handleRegencyChange} disabled={regencies.length === 0} required={!studentToEdit}>
                        <option value="">Pilih Kabupaten</option>
                        {regencies.map(r => (
                            <option key={r.id} value={r.id}>{r.name}</option>
                        ))}
                    </select>
                </div>
                <div className="col form-group">
                    <label>Kecamatan</label>
                    <select className="form-control" onChange={handleDistrictChange} disabled={districts.length === 0} required={!studentToEdit}>
                        <option value="">Pilih Kecamatan</option>
                        {districts.map(d => (
                            <option key={d.id} value={d.id}>{d.name}</option>
                        ))}
                    </select>
                </div>
            </div>

            <div className="form-group">
                <label>Alamat Lengkap (Jalan, RT/RW)</label>
                <textarea className="form-control" rows="3" value={formData.address} onChange={e => setFormData({ ...formData, address: e.target.value })} placeholder="Jl. Mawar No. 12..."></textarea>
            </div>

            <div className="d-flex gap-2 mt-4">
                <button type="submit" className="btn btn-primary">Simpan Data</button>
                <button type="button" className="btn btn-warning" style={{ backgroundColor: '#f3f4f6', color: '#374151' }} onClick={onCancel}>Batal</button>
            </div>
        </form>
    );
};

export default StudentForm;
