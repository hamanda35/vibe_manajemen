const db = require('../config/db');

exports.getProvinces = async (req, res) => {
    try {
        const [rows] = await db.query('SELECT * FROM locations_provinces ORDER BY name');
        res.json(rows);
    } catch (error) {
        res.status(500).json({ message: 'Error fetching provinces' });
    }
};

exports.getRegencies = async (req, res) => {
    try {
        const { province_id } = req.query;
        if (!province_id) return res.status(400).json({ message: 'Province ID required' });

        const [rows] = await db.query('SELECT * FROM locations_regencies WHERE province_id = ? ORDER BY name', [province_id]);
        res.json(rows);
    } catch (error) {
        res.status(500).json({ message: 'Error fetching regencies' });
    }
};

exports.getDistricts = async (req, res) => {
    try {
        const { regency_id } = req.query;
        if (!regency_id) return res.status(400).json({ message: 'Regency ID required' });

        const [rows] = await db.query('SELECT * FROM locations_districts WHERE regency_id = ? ORDER BY name', [regency_id]);
        res.json(rows);
    } catch (error) {
        res.status(500).json({ message: 'Error fetching districts' });
    }
};
