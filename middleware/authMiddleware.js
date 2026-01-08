const jwt = require('jsonwebtoken');

// Middleware untuk verifikasi token
exports.verifyToken = (req, res, next) => {
    const token = req.headers['authorization'];

    if (!token) {
        return res.status(403).json({ message: 'Akses ditolak! Token tidak tersedia.' });
    }

    try {
        // Format token biasanya "Bearer <token>"
        const bearer = token.split(' ');
        const bearerToken = bearer[1];

        const decoded = jwt.verify(bearerToken, process.env.JWT_SECRET);
        req.user = decoded;
        next();
    } catch (error) {
        return res.status(401).json({ message: 'Token tidak valid atau kadaluarsa.' });
    }
};

// Middleware untuk cek role (Admin Only)
exports.isAdmin = (req, res, next) => {
    if (req.user && req.user.role === 'admin') {
        next();
    } else {
        res.status(403).json({ message: 'Akses ditolak! Halaman ini khusus Admin.' });
    }
};
