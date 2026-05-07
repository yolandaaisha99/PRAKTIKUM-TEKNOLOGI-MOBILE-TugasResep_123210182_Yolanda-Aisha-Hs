import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/meal.dart';

class ApiService {
  static const String baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  static Future<List<Meal>> getMealsByCategory(String category) async {
    final response = await http.get(
      Uri.parse('$baseUrl/filter.php?c=$category'),
    );
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final meals = data['meals'] as List?;
      if (meals == null) return [];
      return meals.map((m) => Meal.fromPreview(m)).toList();
    }
    throw Exception('Gagal memuat daftar resep');
  }

  static Future<List<Meal>> getMealsByFirstLetter(String letter) async {
    final response = await http.get(
      Uri.parse('$baseUrl/search.php?f=$letter'),
    );
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final meals = data['meals'] as List?;
      if (meals == null) return [];
      return meals.map((m) => Meal.fromPreview(m)).toList();
    }
    throw Exception('Gagal memuat daftar resep');
  }

  static Future<Meal?> getMealById(String id) async {
    final response = await http.get(
      Uri.parse('$baseUrl/lookup.php?i=$id'),
    );
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final meals = data['meals'] as List?;
      if (meals == null || meals.isEmpty) return null;
      return Meal.fromJson(meals[0]);
    }
    throw Exception('Gagal memuat detail resep');
  }

  static Future<List<String>> getCategories() async {
    final response = await http.get(
      Uri.parse('$baseUrl/categories.php'),
    );
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final categories = data['categories'] as List?;
      if (categories == null) return [];
      return categories
          .map((c) => c['strCategory'].toString())
          .toList();
    }
    throw Exception('Gagal memuat kategori');
  }
}
