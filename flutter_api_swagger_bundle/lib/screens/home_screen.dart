import 'package:flutter/material.dart';
import '../auth_service.dart';
import '../api_service.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final auth = AuthService(baseUrl: "https://example.com/api"); // replace
  final api = ApiService(baseUrl: "https://example.com/api"); // replace
  String _data = '';
  bool _loading = false;

  void _load() async {
    setState(() { _loading = true; });
    final token = await auth.getToken();
    try {
      final res = await api.getData('protected', token ?? '');
      setState(() { _data = res.toString(); });
    } catch (e) {
      setState(() { _data = 'Error: \$e'; });
    } finally {
      setState(() { _loading = false; });
    }
  }

  void _logout() async {
    await auth.logout();
    Navigator.pushReplacementNamed(context, '/');
  }

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('الصفحة الرئيسية'), actions: [
        IconButton(icon: Icon(Icons.logout), onPressed: _logout)
      ]),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: _loading ? Center(child: CircularProgressIndicator()) : SingleChildScrollView(child: Text(_data)),
      ),
    );
  }
}
