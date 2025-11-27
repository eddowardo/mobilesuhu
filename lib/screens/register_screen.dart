import 'package:flutter/material.dart';
import '../services/api_service.dart';

class RegisterScreen extends StatefulWidget {
  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _usernameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  String? _message;
  bool _loading = false;

  Future<void> _register() async {
    setState(() {
      _loading = true;
      _message = null;
    });
    final success = await ApiService().register(
      _usernameController.text,
      _emailController.text,
      _passwordController.text,
    );
    setState(() {
      _loading = false;
    });
    if (success) {
      // Navigasi otomatis ke login setelah registrasi berhasil
      Navigator.pushReplacementNamed(context, '/login');
    } else {
      setState(() {
        _message = 'Registrasi gagal.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Register')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _usernameController,
              decoration: InputDecoration(labelText: 'Username'),
            ),
            TextField(
              controller: _emailController,
              decoration: InputDecoration(labelText: 'Email'),
            ),
            TextField(
              controller: _passwordController,
              decoration: InputDecoration(labelText: 'Password'),
              obscureText: true,
            ),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: _loading ? null : _register,
              child: _loading ? CircularProgressIndicator() : Text('Register'),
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
