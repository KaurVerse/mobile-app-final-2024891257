import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:recipe_explorer/models/category.dart';
import 'package:recipe_explorer/models/meal.dart';

/// An error with a friendly message we can show to the user.
/// (Same idea as WeatherException in the Weather App.)
class MealApiException implements Exception {
  const MealApiException(this.message);
  final String message;

  @override
  String toString() => message;
}

/// Talks to TheMealDB. ALL internet calls of the app live here.
/// Docs: https://www.themealdb.com/api.php
class MealApi {
  static const String _host = 'www.themealdb.com';
  static const String _basePath = '/api/json/v1/1'; // "1" = free test key

  /// Sends one GET request and returns the decoded JSON.
  /// Every public method below uses this, so error handling is in ONE place.
  Future<Map<String, dynamic>> _get(String endpoint,
      [Map<String, String>? query]) async {
    // Uri.https builds the URL safely, e.g. a space in "chicken curry".
    final Uri url = Uri.https(_host, '$_basePath/$endpoint', query);

    final http.Response response;
    try {
      response = await http.get(url).timeout(const Duration(seconds: 10));
    } on TimeoutException {
      throw const MealApiException('The server is too slow. Please try again.');
    } catch (_) {
      throw const MealApiException(
          'No internet connection. Please check your network.');
    }

    if (response.statusCode != 200) {
      throw MealApiException(
          'Server error (${response.statusCode}). Please try again.');
    }
    return jsonDecode(response.body) as Map<String, dynamic>;
  }

  /// Turns {"meals": [...]} into a List<Meal>.
  /// IMPORTANT: when nothing is found TheMealDB sends {"meals": null},
  /// not an empty list. We return [] so the app never crashes.
  List<Meal> _mealsFrom(Map<String, dynamic> data) {
    final List<dynamic>? list = data['meals'] as List<dynamic>?;
    if (list == null) return [];
    return list
        .map((json) => Meal.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  /// Home screen: all categories.   /categories.php
  Future<List<Category>> fetchCategories() async {
    final data = await _get('categories.php');
    final List<dynamic>? list = data['categories'] as List<dynamic>?;
    if (list == null) return [];
    return list
        .map((json) => Category.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  /// Meal list screen: meals in one category.   /filter.php?c=Seafood
  /// Note: these meals only have id, name and thumbnail.
  Future<List<Meal>> fetchMealsByCategory(String category) async {
    final data = await _get('filter.php', {'c': category});
    return _mealsFrom(data);
  }

  /// Detail screen: the full recipe of one meal.   /lookup.php?i=52772
  Future<Meal> fetchMealDetail(String id) async {
    final data = await _get('lookup.php', {'i': id});
    final List<Meal> meals = _mealsFrom(data);
    if (meals.isEmpty) {
      throw const MealApiException('Recipe not found.');
    }
    return meals.first;
  }

  /// Search screen: meals whose name matches.   /search.php?s=chicken
  /// Returns an empty list when nothing is found.
  Future<List<Meal>> searchMeals(String name) async {
    final data = await _get('search.php', {'s': name});
    return _mealsFrom(data);
  }
   
    /// Bonus: one random meal (full recipe).   /random.php
  Future<Meal> fetchRandomMeal() async {
    final data = await _get('random.php');
    final List<Meal> meals = _mealsFrom(data);
    if (meals.isEmpty) {
      throw const MealApiException('Could not find a random recipe.');
    }
    return meals.first;
  }
}