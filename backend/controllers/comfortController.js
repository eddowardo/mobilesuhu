const SensorData = require('../models/SensorData');

function getComfortStatus(temperature, humidity) {
  if (temperature >= 22 && temperature <= 28 && humidity >= 40 && humidity <= 60) {
    return { status: 'Nyaman', recommendation: 'Tidak ada tindakan khusus.' };
  } else if (temperature > 28) {
    return { status: 'Terlalu Panas', recommendation: 'Turunkan suhu ruangan atau nyalakan AC.' };
  } else if (temperature < 22) {
    return { status: 'Terlalu Dingin', recommendation: 'Naikkan suhu ruangan atau matikan AC.' };
  } else {
    return { status: 'Kondisi tidak ideal', recommendation: 'Periksa suhu dan kelembapan.' };
  }
}

exports.getComfortStatus = async (req, res) => {
  try {
    const latest = await SensorData.findOne({ user: req.user.id }).sort({ createdAt: -1 });
    if (!latest) {
      return res.status(404).json({ message: 'No sensor data found' });
    }
    const result = getComfortStatus(latest.temperature, latest.humidity);
    res.json({ ...result, temperature: latest.temperature, humidity: latest.humidity });
  } catch (err) {
    res.status(500).json({ message: 'Server error' });
  }
};
