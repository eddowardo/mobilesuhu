const SensorData = require('../models/SensorData');

exports.getForecast = async (req, res) => {
  try {
    // Ambil 20 data terakhir untuk prediksi
    const data = await SensorData.find().sort({ createdAt: -1 }).limit(20);
    if (!data.length) {
      return res.status(404).json({ message: 'No sensor data found' });
    }
    // Prediksi sederhana: suhu terbaru + (suhu terbaru - suhu pertama)
    if (data.length === 1) {
      res.json({ forecast: { temperature: data[0].temperature, humidity: data[0].humidity }, source: 'Single data point (latest)' });
      return;
    }
    const first = data[data.length - 1];
    const last = data[0];
    const predTemp = last.temperature + (last.temperature - first.temperature);
    const predHum = last.humidity + (last.humidity - first.humidity);
    res.json({ forecast: { temperature: predTemp, humidity: predHum }, source: 'Simple delta prediction 2 hours ahead' });
  } catch (err) {
    res.status(500).json({ message: 'Server error' });
  }
};
