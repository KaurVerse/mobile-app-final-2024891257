import 'package:material_ui/material_ui.dart';
import 'package:recipe_explorer/screens/main_screen.dart';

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
      title: 'Global Tadka',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: kAppColor, // buttons, icons, highlights
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          backgroundColor: kAppColor, // app bar background
          foregroundColor: Color(0xFFF5F5F5), // app bar title and icons
        ),
                navigationBarTheme: NavigationBarThemeData(
          indicatorColor: Colors.amber.shade200, // highlight behind the selected tab
        ),
      ),
      scrollBehavior: const MaterialScrollBehavior().copyWith(overscroll: false),
      home: const MainScreen(),
    );
  }
}