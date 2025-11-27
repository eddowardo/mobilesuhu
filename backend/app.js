// MQTT integration
const mqtt = require('mqtt');
const SensorData = require('./models/SensorData');
const MQTT_BROKER = process.env.MQTT_BROKER || 'mqtt://103.151.63.83:1883'; // Ganti dengan IP broker yang benar
const mqttClient = mqtt.connect(MQTT_BROKER);

mqttClient.on('connect', () => {
  console.log('Connected to MQTT broker:', MQTT_BROKER);
  mqttClient.subscribe('iot/sensor', (err) => {
    if (err) {
      console.error('Failed to subscribe to topic:', err);
    } else {
      console.log('Subscribed to topic iot/sensor');
    }
  });
});
mqttClient.on('error', (err) => {
  console.error('MQTT connection error:', err);
});

mqttClient.on('message', async (topic, message) => {
  try {
    const data = JSON.parse(message.toString());
    // Format: {"suhu":30.90,"kelembapan":80.10}
    if (data.suhu && data.kelembapan) {
      const sensorData = new SensorData({
        temperature: data.suhu,
        humidity: data.kelembapan,
        // user: null // Jika ingin dihubungkan ke user tertentu, tambahkan logika di sini
      });
      await sensorData.save();
      console.log('Sensor data saved from MQTT:', data);
    }
  } catch (err) {
    console.error('Error saving MQTT sensor data:', err);
  }
});
const express = require('express');
const mongoose = require('mongoose');
const cors = require('cors');
require('dotenv').config();

const app = express();
app.use(express.json());
app.use(cors());

// Import routes
const authRoutes = require('./routes/auth');
const sensorRoutes = require('./routes/sensor');
const dashboardRoutes = require('./routes/dashboard');
const comfortRoutes = require('./routes/comfort');
const forecastRoutes = require('./routes/forecast');

// Use routes
app.use('/users', authRoutes);
app.use('/api', sensorRoutes);
app.use('/', dashboardRoutes);
app.use('/api', comfortRoutes);
app.use('/api', forecastRoutes);

// Connect to MongoDB
mongoose.connect(process.env.MONGO_URI, {
  useNewUrlParser: true,
  useUnifiedTopology: true,
}).then(() => {
  console.log('Connected to MongoDB');
}).catch((err) => {
  console.error('MongoDB connection error:', err);
});

const PORT = process.env.PORT || 5000;
app.listen(PORT, '0.0.0.0', () => {
  console.log(`Server running on port ${PORT}`);
});
