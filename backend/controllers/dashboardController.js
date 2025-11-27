const SensorData = require('../models/SensorData');

exports.getDashboard = async (req, res) => {
  try {
    const latest = await SensorData.findOne().sort({ createdAt: -1 });
    let status = 'Nyaman';
    let rekomendasi = 'Tidak ada rekomendasi.';
    if (latest) {
      if (latest.temperature > 30) {
        status = 'Tidak Nyaman (Terlalu Panas)';
        rekomendasi = 'Turunkan suhu ruangan atau gunakan pendingin.';
      } else if (latest.temperature < 25) {
        status = 'Tidak Nyaman (Terlalu Dingin)';
        rekomendasi = 'Naikkan suhu ruangan atau gunakan penghangat.';
      } else {
        status = 'Nyaman';
        rekomendasi = 'Tidak ada rekomendasi.';
      }
    }
    res.json({
      latestSensor: latest || null,
      comfortStatus: status,
      rekomendasi,
      notification: status !== 'Nyaman' ? rekomendasi : null,
    });
  } catch (err) {
    res.status(500).json({ message: 'Server error' });
  }
};

exports.home = (req, res) => {
  // Redirect logic: client-side
  res.json({ message: 'Welcome to the mobile app backend!' });
};
