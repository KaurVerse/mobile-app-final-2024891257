import 'package:flutter_test/flutter_test.dart';
import 'package:recipe_explorer/models/category.dart';
import 'package:recipe_explorer/models/meal.dart';

// Run with:  flutter test
void main() {
  test('Meal.fromJson keeps only non-empty ingredients', () {
    final meal = Meal.fromJson({
      'idMeal': '52772',
      'strMeal': 'Teriyaki Chicken Casserole',
      'strCategory': 'Chicken',
      'strArea': 'Japanese',
      'strInstructions': 'Preheat oven to 350 F.',
      'strMealThumb': 'https://example.com/meal.jpg',
      'strIngredient1': 'soy sauce',
      'strMeasure1': '3/4 cup',
      'strIngredient2': 'water',
      'strMeasure2': '1/2 cup',
      'strIngredient3': '',   // empty -> skipped
      'strMeasure3': '',
      'strIngredient4': null, // null -> skipped
    });

    expect(meal.name, 'Teriyaki Chicken Casserole');
    expect(meal.area, 'Japanese');
    expect(meal.ingredients, ['3/4 cup soy sauce', '1/2 cup water']);
  });

  test('Meal.fromJson works with only 3 fields (like filter.php)', () {
    final meal = Meal.fromJson({
      'idMeal': '1',
      'strMeal': 'Fish pie',
      'strMealThumb': 'https://example.com/fish.jpg',
    });

    expect(meal.name, 'Fish pie');
    expect(meal.area, '');
    expect(meal.ingredients, isEmpty);
  });

  test('Category.fromJson reads name and image', () {
    final category = Category.fromJson({
      'idCategory': '1',
      'strCategory': 'Beef',
      'strCategoryThumb': 'https://example.com/beef.png',
      'strCategoryDescription': 'Beef is...',
    });

    expect(category.name, 'Beef');
    expect(category.thumbnail, 'https://example.com/beef.png');
  });
}