const express = require('express');
const router = express.Router();
const forecastController = require('../controllers/forecastController');
const auth = require('../middleware/authMiddleware');

router.get('/forecast', auth, forecastController.getForecast);

module.exports = router;
