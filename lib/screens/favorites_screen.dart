import 'package:material_ui/material_ui.dart';
import 'package:recipe_explorer/models/meal.dart';
import 'package:recipe_explorer/screens/meal_detail_screen.dart';
import 'package:recipe_explorer/services/favorites_storage.dart';
import 'package:recipe_explorer/widgets/meal_card.dart';

/// Lists all meals saved on the device.
class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  final FavoritesStorage _storage = FavoritesStorage();

  List<Meal> _favorites = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    final List<Meal> favorites = await _storage.loadFavorites();
    if (!mounted) return;
    setState(() {
      _favorites = favorites;
      _isLoading = false;
    });
  }

  Future<void> _openMeal(Meal meal) async {
    // "await" waits until the user comes BACK from the detail screen...
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => MealDetailScreen(meal: meal)),
    );
    // ...then we reload, in case they removed the heart there.
    _loadFavorites();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Favorites')),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());  
    }
    if (_favorites.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(32.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.favorite_border, size: 72.0, color: Colors.grey),
              SizedBox(height: 16.0),
              Text(
                'No favorites yet.\nTap the heart on a recipe to save it.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16.0),
              ),
            ],
          ),
        ),
      );
    }
    return ListView.builder(
      itemCount: _favorites.length,
      itemBuilder: (context, index) {
        final Meal meal = _favorites[index];
        return MealCard(meal: meal, onTap: () => _openMeal(meal));
      },
    );
  }
}