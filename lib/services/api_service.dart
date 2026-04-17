import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/character.dart';

class ApiService {
  static const String baseUrl = 'https://rickandmortyapi.com/api';

  Future<List<Character>> getCharacters(int page) async {
    final url = Uri.parse('$baseUrl/character?page=$page');
    print('Запрос: $url');
    
    final response = await http.get(url);
    print('Статус ответа: ${response.statusCode}');
    
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List results = data['results'];
      print('Найдено персонажей: ${results.length}');
      return results.map((json) => Character.fromJson(json)).toList();
    } else {
      throw Exception('Не удалось загрузить персонажей. Код: ${response.statusCode}');
    }
  }
}