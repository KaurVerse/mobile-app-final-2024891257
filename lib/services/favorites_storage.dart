import 'dart:convert';

import 'package:recipe_explorer/models/meal.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Saves favorite meals on the device, so they are still there
/// after the app is closed and opened again.
///
/// shared_preferences can only store simple values, so each Meal is
/// saved as a JSON string:  Meal -> toJson() -> jsonEncode -> String
class FavoritesStorage {
  static const String _key = 'favorite_meals';

  /// Reads all saved meals. Returns [] if nothing is saved yet.
  Future<List<Meal>> loadFavorites() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final List<String> saved = prefs.getStringList(_key) ?? [];
    return saved
        .map((text) => Meal.fromJson(jsonDecode(text) as Map<String, dynamic>))
        .toList();
  }

  /// Writes the whole list back to the device.
  Future<void> _saveFavorites(List<Meal> meals) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final List<String> data =
        meals.map((meal) => jsonEncode(meal.toJson())).toList();
    await prefs.setStringList(_key, data);
  }

  /// Is this meal already a favorite?
  Future<bool> isFavorite(String mealId) async {
    final List<Meal> favorites = await loadFavorites();
    return favorites.any((meal) => meal.id == mealId);
  }

  /// Adds the meal if it is not saved, removes it if it is.
  /// Returns true if the meal IS a favorite now.
  Future<bool> toggleFavorite(Meal meal) async {
    final List<Meal> favorites = await loadFavorites();
    final bool alreadySaved = favorites.any((m) => m.id == meal.id);

    if (alreadySaved) {
      favorites.removeWhere((m) => m.id == meal.id);
    } else {
      favorites.add(meal);
    }
    await _saveFavorites(favorites);
    return !alreadySaved;
  }
}