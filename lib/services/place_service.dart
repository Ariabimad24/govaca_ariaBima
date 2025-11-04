import 'dart:convert';
import 'package:http/http.dart' as http;
import '../utils/constant.dart';

class PlaceService {
  Future<List<dynamic>> fetchPlacesByCity(String token, int cityId) async {
    final response = await http.get(
      Uri.parse('$baseUrl/cities/$cityId'),
      headers: {'Authorization': 'Bearer $token'},
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['places'] ?? [];
    } else {
      print('Gagal ambil tempat wisata: ${response.body}');
      return [];
    }
  }
}
