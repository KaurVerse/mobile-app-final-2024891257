import 'package:material_ui/material_ui.dart';

/// Favorites screen. Step 9 shows the saved meals.
class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Favorites')),
      body: const Center(child: Text('Your favorite meals will appear here')),
    );
  }
}