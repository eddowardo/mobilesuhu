const SensorData = require('../models/SensorData');

exports.createSensorData = async (req, res) => {
  try {
    const { temperature, humidity } = req.body;
    const userId = req.user.id;
    const sensorData = new SensorData({ temperature, humidity, user: userId });
    await sensorData.save();
    res.status(201).json({ message: 'Sensor data saved' });
  } catch (err) {
    res.status(500).json({ message: 'Server error' });
  }
};

exports.getLatestSensorData = async (req, res) => {
  try {
    const latest = await SensorData.findOne().sort({ createdAt: -1 });
    if (!latest) return res.status(404).json({ message: 'No sensor data found' });
    res.json(latest);
  } catch (err) {
    res.status(500).json({ message: 'Server error' });
  }
};

exports.getComfortStatus = async (req, res) => {
  try {
    const latest = await SensorData.findOne().sort({ createdAt: -1 });
    if (!latest) return res.status(404).json({ message: 'No sensor data found' });
    let status = 'Nyaman';
    let rekomendasi = 'Tidak ada rekomendasi.';
    if (latest.temperature > 30) {
      status = 'Terlalu Panas';
      rekomendasi = 'Turunkan suhu ruangan atau gunakan pendingin.';
    } else if (latest.temperature < 18) {
      status = 'Terlalu Dingin';
      rekomendasi = 'Naikkan suhu ruangan atau gunakan penghangat.';
    }
    res.json({ status, rekomendasi, temperature: latest.temperature, humidity: latest.humidity });
  } catch (err) {
    res.status(500).json({ message: 'Server error' });
  }
};

exports.getForecast = async (req, res) => {
  try {
    // Dummy forecast: gunakan data terakhir sebagai prediksi
    const latest = await SensorData.findOne().sort({ createdAt: -1 });
    if (!latest) return res.status(404).json({ message: 'No sensor data found' });
    const forecast = [];
    for (let i = 1; i <= 6; i++) {
      forecast.push({
        hour: i,
        temperature: latest.temperature + Math.random() - 0.5,
        humidity: latest.humidity + Math.random() - 0.5,
      });
    }
    res.json(forecast);
  } catch (err) {
    res.status(500).json({ message: 'Server error' });
  }
};
