import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/category_model.dart';
import '../models/meal_model.dart';

class ApiService {
  static const String _base = 'https://www.themealdb.com/api/json/v1/1';

  Future<List<CategoryModel>> fetchCategories() async {
    final uri = Uri.parse('$_base/categories.php');
    final res = await http.get(uri);

    if (res.statusCode != 200) {
      throw Exception('Failed to load categories (status ${res.statusCode})');
    }

    final Map<String, dynamic> json = jsonDecode(res.body);
    final List? raw = json['categories'] as List?;
    if (raw == null) return [];

    return raw
        .map((e) => CategoryModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<List<MealModel>> fetchMealsByCategory(String category) async {
    final uri = Uri.parse('$_base/filter.php?c=${Uri.encodeComponent(category)}');
    final res = await http.get(uri);

    if (res.statusCode != 200) {
      throw Exception('Failed to load meals for category (status ${res.statusCode})');
    }

    final Map<String, dynamic> json = jsonDecode(res.body);
    final List? raw = json['meals'] as List?;
    if (raw == null) return [];

    return raw
        .map((e) => MealModel.fromFilterJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<List<MealModel>> searchMeals(String query) async {
    final uri = Uri.parse('$_base/search.php?s=${Uri.encodeComponent(query)}');
    final res = await http.get(uri);

    if (res.statusCode != 200) {
      throw Exception('Failed to search meals (status ${res.statusCode})');
    }

    final Map<String, dynamic> json = jsonDecode(res.body);
    final List? raw = json['meals'] as List?;
    if (raw == null) return [];

    return raw
        .map((e) => MealModel.fromLookupJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<MealModel?> getMealById(String id) async {
    final uri = Uri.parse('$_base/lookup.php?i=${Uri.encodeComponent(id)}');
    final res = await http.get(uri);

    if (res.statusCode != 200) {
      throw Exception('Failed to get meal by id (status ${res.statusCode})');
    }

    final Map<String, dynamic> json = jsonDecode(res.body);
    final List? raw = json['meals'] as List?;
    if (raw == null || raw.isEmpty) return null;

    return MealModel.fromLookupJson(raw[0] as Map<String, dynamic>);
  }

  Future<MealModel?> getRandomMeal() async {
    final uri = Uri.parse('$_base/random.php');
    final res = await http.get(uri);

    if (res.statusCode != 200) {
      throw Exception('Failed to fetch random meal (status ${res.statusCode})');
    }

    final Map<String, dynamic> json = jsonDecode(res.body);
    final List? raw = json['meals'] as List?;
    if (raw == null || raw.isEmpty) return null;

    return MealModel.fromLookupJson(raw[0] as Map<String, dynamic>);
  }
}
