import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/spell_model.dart';
import '../models/book_model.dart';

class ApiService {
  static const String baseUrl = 'https://potterapi-fedeperin.vercel.app/en';

  Future<List<BookModel>> getBooks() async {
    final response = await http.get(Uri.parse('$baseUrl/books'));
    if (response.statusCode == 200) {
      Iterable l = json.decode(response.body);
      return List<BookModel>.from(l.map((model) => BookModel.fromJson(model)));
    } else {
      throw Exception('Failed to load books');
    }
  }

  Future<List<SpellModel>> getSpells() async {
    final response = await http.get(Uri.parse('$baseUrl/spells'));
    if (response.statusCode == 200) {
      Iterable l = json.decode(response.body);
      return List<SpellModel>.from(
        l.map((model) => SpellModel.fromJson(model)),
      );
    } else {
      throw Exception('Failed to load spells');
    }
  }
}
