import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/character.dart';

class ApiService {
  static const String baseUrl = 'https://thesimpsonsapi.com/api';

  // 🔹 Obtener characters con paginación
  Future<Map<String, dynamic>> fetchCharacters({int page = 1}) async {
    final response = await http.get(Uri.parse('$baseUrl/characters?page=$page'));

    if (response.statusCode == 200) {
      final Map<String, dynamic> jsonResponse = json.decode(response.body);

      final List<dynamic> results = jsonResponse['results'];
      final List<Character> characters =
          results.map((e) => Character.fromJson(e)).toList();

      return {
        'characters': characters,
        'next': jsonResponse['next'],
        'prev': jsonResponse['prev'],
        'pages': jsonResponse['pages'],
        'count': jsonResponse['count'],
      };
    } else {
      throw Exception('Failed to load characters');
    }
  }
}
