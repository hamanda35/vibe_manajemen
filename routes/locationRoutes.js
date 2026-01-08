const express = require('express');
const router = express.Router();
const { getProvinces, getRegencies, getDistricts } = require('../controllers/locationController');

router.get('/provinces', getProvinces);
router.get('/regencies', getRegencies);
router.get('/districts', getDistricts);

module.exports = router;
