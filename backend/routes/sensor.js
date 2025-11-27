const express = require('express');
const router = express.Router();
const sensorController = require('../controllers/sensorController');
const authMiddleware = require('../middleware/authMiddleware');

router.post('/sensor-data', authMiddleware, sensorController.createSensorData);
router.get('/latest-sensor-data', authMiddleware, sensorController.getLatestSensorData);
router.get('/comfort-status', authMiddleware, sensorController.getComfortStatus);
router.get('/forecast', authMiddleware, sensorController.getForecast);

module.exports = router;
