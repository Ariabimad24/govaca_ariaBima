import 'dart:convert';
import 'package:http/http.dart' as http;
import '../utils/constant.dart';

class FavoriteService {
  Future<List<dynamic>> fetchFavorites(String token, int userId) async {
    final url = Uri.parse('$baseUrl/users/$userId/favorites');
    final response = await http.get(
      url,
      headers: {'Authorization': 'Bearer $token'},
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      print('Gagal ambil favorit: ${response.body}');
      return [];
    }
  }

  Future<bool> addFavorite(String token, int placeId) async {
    final response = await http.post(
      Uri.parse('$baseUrl/favorites'),
      headers: {'Authorization': 'Bearer $token'},
      body: {'place_id': placeId.toString()},
    );

    return response.statusCode == 200;
  }
}
