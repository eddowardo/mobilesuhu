const express = require('express');
const router = express.Router();
const comfortController = require('../controllers/comfortController');
const auth = require('../middleware/authMiddleware');

router.get('/comfort-status', auth, comfortController.getComfortStatus);

module.exports = router;
