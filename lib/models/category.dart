/// One meal category from TheMealDB, for example "Seafood".
/// Comes from: /categories.php
class Category {
  const Category({
    required this.id,
    required this.name,
    required this.thumbnail,
    required this.description,
  });

  final String id;          // "idCategory"
  final String name;        // "strCategory"
  final String thumbnail;   // "strCategoryThumb" (image URL)
  final String description; // "strCategoryDescription"

  /// Builds a Category from one item of the "categories" list.
  /// `?? ''` gives an empty string if a field is missing, so the app never crashes.
  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['idCategory'] as String? ?? '',
      name: json['strCategory'] as String? ?? '',
      thumbnail: json['strCategoryThumb'] as String? ?? '',
      description: json['strCategoryDescription'] as String? ?? '',
    );
  }
}