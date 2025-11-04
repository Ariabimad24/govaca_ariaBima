import 'dart:convert';
import 'package:http/http.dart' as http;
import '../utils/constant.dart';

class ApiService {
  // LOGIN
  Future<Map<String, dynamic>?> login(String email, String password) async {
    final url = Uri.parse('$baseUrl/login');
    final response = await http.post(
      url,
      body: {'email': email, 'password': password},
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      print('Login gagal: ${response.body}');
      return null;
    }
  }

  // REGISTER
  Future<Map<String, dynamic>?> register(
    String name,
    String email,
    String password,
    String passwordConfirmation,
  ) async {
    final url = Uri.parse('$baseUrl/register');
    final response = await http.post(
      url,
      body: {
        'name': name,
        'email': email,
        'password': password,
        'password_confirmation':
            passwordConfirmation, // sesuai validation Laravel
      },
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return jsonDecode(response.body);
    } else {
      print('Register gagal: ${response.body}');
      return null;
    }
  }

  // LOGOUT
  Future<bool> logout(String token) async {
    final url = Uri.parse('$baseUrl/logout');
    final response = await http.delete(
      url,
      headers: {
        'Authorization': 'Bearer $token', // pakai token user
      },
    );

    if (response.statusCode == 200) {
      return true;
    } else {
      print('Logout gagal: ${response.body}');
      return false;
    }
  }
}
