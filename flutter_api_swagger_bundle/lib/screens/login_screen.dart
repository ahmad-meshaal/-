import 'package:flutter/material.dart';
import '../auth_service.dart';

class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passController = TextEditingController();
  bool _loading = false;
  final auth = AuthService(baseUrl: "https://example.com/api"); // replace with your API

  void _submit() async {
    setState(() { _loading = true; });
    final ok = await auth.login(_emailController.text, _passController.text);
    setState(() { _loading = false; });
    if (ok) {
      Navigator.pushReplacementNamed(context, '/home');
    } else {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Login failed')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('تسجيل دخول')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: _emailController, decoration: InputDecoration(labelText: 'البريد')),
            TextField(controller: _passController, decoration: InputDecoration(labelText: 'كلمة المرور'), obscureText: true),
            SizedBox(height: 20),
            _loading ? CircularProgressIndicator() :
            ElevatedButton(onPressed: _submit, child: Text('دخول')),
          ],
        ),
      ),
    );
  }
}
