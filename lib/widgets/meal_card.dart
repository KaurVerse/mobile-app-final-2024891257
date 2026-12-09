import 'package:material_ui/material_ui.dart';
import 'package:recipe_explorer/models/meal.dart';

/// One row in a meal list: thumbnail + name.
/// Reused on the Meal list, Search and Favorites screens.
class MealCard extends StatelessWidget {
  const MealCard({super.key, required this.meal, required this.onTap});

  final Meal meal;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 6.0),
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        contentPadding: const EdgeInsets.all(8.0),
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(8.0), // rounded image corners
          child: Image.network(
            meal.thumbnail,
            width: 64.0,
            height: 64.0,
            fit: BoxFit.cover, // fill the square, cut the edges if needed
            errorBuilder: (context, error, stackTrace) => const SizedBox(
              width: 64.0,
              height: 64.0,
              child: Icon(Icons.broken_image),
            ),
          ),
        ),
        title: Text(
          meal.name,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}