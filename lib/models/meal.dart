/// One meal from TheMealDB.
///
/// The same class is used for two kinds of answers:
///  - filter.php gives ONLY idMeal, strMeal, strMealThumb (for lists)
///  - lookup.php and search.php give ALL fields (for the detail screen)
/// So the extra fields have default values ('' or an empty list).
class Meal {
  const Meal({
    required this.id,
    required this.name,
    required this.thumbnail,
    this.category = '',
    this.area = '',
    this.instructions = '',
    this.youtube = '',
    this.ingredients = const [],
  });

  final String id;           // "idMeal", e.g. "52772"
  final String name;         // "strMeal"
  final String thumbnail;    // "strMealThumb" (image URL)
  final String category;     // "strCategory", e.g. "Chicken"
  final String area;         // "strArea", e.g. "Japanese"
  final String instructions; // "strInstructions"
  final String youtube;      // "strYoutube" (for the bonus video button)
  final List<String> ingredients; // e.g. ["3/4 cup soy sauce", "1/2 cup water"]

  factory Meal.fromJson(Map<String, dynamic> json) {
    // Ingredients are NOT a list in the JSON. They come as 20 separate fields:
    // strIngredient1..strIngredient20 and strMeasure1..strMeasure20.
    // Unused ones are "" or null, so we keep only the non-empty ones.
    final List<String> ingredients = [];
    for (int i = 1; i <= 20; i++) {
      final String name = (json['strIngredient$i'] ?? '').toString().trim();
      final String measure = (json['strMeasure$i'] ?? '').toString().trim();
      if (name.isNotEmpty) {
        ingredients.add('$measure $name'.trim());
      }
    }

    return Meal(
      id: json['idMeal'] as String? ?? '',
      name: json['strMeal'] as String? ?? '',
      thumbnail: json['strMealThumb'] as String? ?? '',
      category: json['strCategory'] as String? ?? '',
      area: json['strArea'] as String? ?? '',
      instructions: json['strInstructions'] as String? ?? '',
      youtube: json['strYoutube'] as String? ?? '',
      ingredients: ingredients,
    );
  }

  /// Turns a Meal back into a Map. We need this in Step 9 to SAVE
  /// favorites with shared_preferences. We only save the 3 fields the
  /// Favorites list needs; the full recipe is loaded again by id.
  Map<String, dynamic> toJson() {
    return {
      'idMeal': id,
      'strMeal': name,
      'strMealThumb': thumbnail,
    };
  }
}