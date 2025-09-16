import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  final String baseUrl;
  ApiService({required this.baseUrl});

  Future<dynamic> getData(String endpoint, String token) async {
    final response = await http.get(
      Uri.parse('\$baseUrl/\$endpoint'),
      headers: {
        "Authorization": "Bearer \$token",
        "Content-Type": "application/json",
      },
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Failed: \${response.statusCode} - \${response.body}");
    }
  }

  Future<dynamic> postData(String endpoint, Map<String, dynamic> body, String? token) async {
    final response = await http.post(
      Uri.parse('\$baseUrl/\$endpoint'),
      headers: {
        "Authorization": token != null ? "Bearer \$token" : "",
        "Content-Type": "application/json",
      },
      body: jsonEncode(body),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Failed: \${response.statusCode} - \${response.body}");
    }
  }
}
