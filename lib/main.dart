
import 'package:material_ui/material_ui.dart';
import 'package:recipe_explorer/screens/home_screen.dart';


/// The app's main color. Change ONLY this line to change the whole theme.
const Color kAppColor = Colors.indigo;

void main() {
  runApp(const RecipeApp());
}

/// The root of the app. It sets the app name and the color theme.
class RecipeApp extends StatelessWidget {
  const RecipeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Recipe Explorer',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: kAppColor, // buttons, icons, highlights
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          backgroundColor: kAppColor, // app bar background
          foregroundColor: Color(0xFFF5F5F5), // app bar title and icons
        ),
      ),
      home: const HomeScreen(),
    );
  }
}


// import 'package:material_ui/material_ui.dart';
// import 'package:recipe_explorer/screens/home_screen.dart';
// import 'package:recipe_explorer/services/meal_api.dart';

// /// The app's main color. Change ONLY this line to change the whole theme.
// const Color kAppColor = Colors.indigo;

// void main() async {
//   // TEMPORARY test of MealApi. Remove after Step 3.
//   final api = MealApi();
//   final categories = await api.fetchCategories();
//   debugPrint('Categories: ${categories.length}, first: ${categories.first.name}');

//   final seafood = await api.fetchMealsByCategory('Seafood');
//   debugPrint('Seafood meals: ${seafood.length}');

//   final meal = await api.fetchMealDetail('52772');
//   debugPrint('Detail: ${meal.name}, ${meal.area}, ${meal.ingredients.length} ingredients');

//   final nothing = await api.searchMeals('xyzxyz');
//   debugPrint('Search xyzxyz: ${nothing.length} results (should be 0, no crash)');

//   runApp(const RecipeApp());
// }

// /// The root of the app. It sets the app name and the color theme.
// class RecipeApp extends StatelessWidget {
//   const RecipeApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Recipe Explorer',
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(
//         colorSchemeSeed: kAppColor,
//         useMaterial3: true,
//         appBarTheme: const AppBarTheme(
//           backgroundColor: kAppColor,
//           foregroundColor: Color(0xFFF5F5F5),
//         ),
//       ),
//       home: const HomeScreen(),
//     );
//   }
// }