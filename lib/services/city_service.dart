import 'dart:convert';
import 'package:http/http.dart' as http;
import '../utils/constant.dart';

class CityService {
  Future<List<dynamic>> fetchCities(String token) async {
    final response = await http.get(
      Uri.parse('$baseUrl/cities'),
      headers: {'Authorization': 'Bearer $token'},
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      print('Gagal mengambil data kota: ${response.body}');
      return [];
    }
  }
}
