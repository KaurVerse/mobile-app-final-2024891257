import 'package:material_ui/material_ui.dart';
import 'package:recipe_explorer/screens/home_screen.dart';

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
      debugShowCheckedModeBanner: false, // hides the red DEBUG banner
      theme: ThemeData(
        colorSchemeSeed: Colors.deepOrange, // your own color
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}