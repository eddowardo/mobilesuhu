import 'package:flutter/material.dart';
import '../services/api_service.dart';

class SensorInputScreen extends StatefulWidget {
  final String token;
  SensorInputScreen({required this.token});

  @override
  State<SensorInputScreen> createState() => _SensorInputScreenState();
}

class _SensorInputScreenState extends State<SensorInputScreen> {
  final _tempController = TextEditingController();
  final _humController = TextEditingController();
  String? _message;
  bool _loading = false;

  Future<void> _submitSensorData() async {
    setState(() {
      _loading = true;
      _message = null;
    });
    final temp = double.tryParse(_tempController.text);
    final hum = double.tryParse(_humController.text);
    if (temp == null || hum == null) {
      setState(() {
        _loading = false;
        _message = 'Input tidak valid!';
      });
      return;
    }
    final success = await ApiService().submitSensorData(widget.token, temp, hum);
    setState(() {
      _loading = false;
      _message = success ? 'Data sensor berhasil dikirim!' : 'Gagal mengirim data sensor.';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Input Data Sensor')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _tempController,
              decoration: InputDecoration(labelText: 'Suhu (°C)'),
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: _humController,
              decoration: InputDecoration(labelText: 'Kelembapan (%)'),
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: _loading ? null : _submitSensorData,
              child: _loading ? CircularProgressIndicator() : Text('Kirim Data'),
            ),
            if (_message != null) ...[
              SizedBox(height: 16),
              Text(_message!, style: TextStyle(color: Colors.blue)),
            ],
          ],
        ),
      ),
    );
  }
}
