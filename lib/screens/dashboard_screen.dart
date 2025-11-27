import 'package:flutter/material.dart';
import 'dart:async';
import '../services/api_service.dart';
import '../services/token_service.dart';

class DashboardScreen extends StatefulWidget {
  final String token;
  DashboardScreen({required this.token});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  Map<String, dynamic>? _dashboardData;
  Map<String, dynamic>? _forecastData;
  bool _loading = true;
  String? _error;

  Timer? _dataTimer;
  Timer? _prediksiTimer;

  @override
  void initState() {
    super.initState();
    _fetchDashboard();
    _fetchForecast();
    _dataTimer = Timer.periodic(Duration(seconds: 2), (timer) {
      if (mounted) {
        _fetchDashboard();
      } else {
        timer.cancel();
      }
    });
    _prediksiTimer = Timer.periodic(Duration(hours: 2), (timer) {
      if (mounted) {
        _fetchForecast();
      } else {
        timer.cancel();
      }
    });
  }

  @override
  void dispose() {
    _dataTimer?.cancel();
    _prediksiTimer?.cancel();
    super.dispose();
  }

  Future<void> _fetchDashboard() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    final data = await ApiService().getDashboard(widget.token);
    setState(() {
      _loading = false;
      if (data == null) {
        _error = 'Gagal mengambil data dashboard.';
      } else {
        _dashboardData = {
          'latest': data['latestSensor'],
          'comfort': {
            'status': data['comfortStatus'],
            'recommendation': data['rekomendasi'],
          }
        };
      }
    });
  }

  Future<void> _fetchForecast() async {
    final data = await ApiService().getForecast(widget.token);
    setState(() {
      if (data != null && data['forecast'] != null) {
        _forecastData = data['forecast'];
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text('Dashboard', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24)),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF6DD5FA), Color(0xFF2980B9)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: _loading
            ? Center(child: CircularProgressIndicator())
            : _error != null
                ? Center(child: Text(_error!, style: TextStyle(color: Colors.red, fontSize: 18)))
                : SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 80),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Card(
                          elevation: 6,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                          child: Padding(
                            padding: const EdgeInsets.all(20.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Icon(Icons.thermostat, color: Colors.blueAccent, size: 32),
                                    SizedBox(width: 10),
                                    Text('Data Sensor Terbaru', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                                  ],
                                ),
                                SizedBox(height: 10),
                                if (_dashboardData?['latest'] != null) ...[
                                  Text('Suhu: ${_dashboardData!['latest']['temperature']}', style: TextStyle(fontSize: 16)),
                                  Text('Kelembapan: ${_dashboardData!['latest']['humidity']}', style: TextStyle(fontSize: 16)),
                                ],
                              ],
                            ),
                          ),
                        ),
                        SizedBox(height: 18),
                        Card(
                          elevation: 6,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                          child: Padding(
                            padding: const EdgeInsets.all(20.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Icon(Icons.emoji_emotions, color: Colors.orange, size: 32),
                                    SizedBox(width: 10),
                                    Text('Status Kenyamanan', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                                  ],
                                ),
                                SizedBox(height: 10),
                                if (_dashboardData?['comfort'] != null) ...[
                                  Text('Status: ${_dashboardData!['comfort']['status']}', style: TextStyle(fontSize: 16)),
                                  Text('Rekomendasi: ${_dashboardData!['comfort']['recommendation']}', style: TextStyle(fontSize: 16)),
                                ],
                              ],
                            ),
                          ),
                        ),
                        SizedBox(height: 18),
                        Card(
                          elevation: 6,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                          child: Padding(
                            padding: const EdgeInsets.all(20.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Icon(Icons.timeline, color: Colors.purple, size: 32),
                                    SizedBox(width: 10),
                                    Text('Prediksi Suhu 2 Jam Kedepan', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                                  ],
                                ),
                                SizedBox(height: 10),
                                if (_forecastData != null) ...[
                                  Text('Suhu: ${_forecastData!['temperature'].toStringAsFixed(2)}', style: TextStyle(fontSize: 16)),
                                  Text('Kelembapan: ${_forecastData!['humidity'].toStringAsFixed(2)}', style: TextStyle(fontSize: 16)),
                                ] else if (_dashboardData?['latest'] != null) ...[
                                  Text('Suhu: ${_dashboardData!['latest']['temperature']}', style: TextStyle(fontSize: 16)),
                                  Text('Kelembapan: ${_dashboardData!['latest']['humidity']}', style: TextStyle(fontSize: 16)),
                                ] else ...[
                                  Text('Data prediksi belum tersedia.', style: TextStyle(fontSize: 16)),
                                ],
                              ],
                            ),
                          ),
                        ),
                        SizedBox(height: 32),
                        Center(
                          child: ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              padding: EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                              backgroundColor: Colors.redAccent,
                            ),
                            icon: Icon(Icons.logout, color: Colors.white),
                            label: Text('Logout', style: TextStyle(fontSize: 18, color: Colors.white)),
                            onPressed: () async {
                              await TokenService.logout();
                              Navigator.pushReplacementNamed(context, '/login');
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
      ),
    );
  }
}
