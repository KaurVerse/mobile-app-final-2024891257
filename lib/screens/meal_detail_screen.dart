import 'package:material_ui/material_ui.dart';
import 'package:recipe_explorer/models/meal.dart';
import 'package:recipe_explorer/services/meal_api.dart';
import 'package:recipe_explorer/widgets/error_view.dart';
import 'package:recipe_explorer/services/favorites_storage.dart';

/// Shows the full recipe of one meal.
/// It receives a "small" Meal (id, name, thumbnail) and loads the full
/// details with lookup.php using the meal's id.
class MealDetailScreen extends StatefulWidget {
  const MealDetailScreen({super.key, required this.meal});

  final Meal meal;

  @override
  State<MealDetailScreen> createState() => _MealDetailScreenState();
}

class _MealDetailScreenState extends State<MealDetailScreen> {
  final MealApi _api = MealApi();
  final FavoritesStorage _storage = FavoritesStorage();
  bool _isFavorite = false;

  Meal? _fullMeal; // null until the full recipe is loaded
  bool _isLoading = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _loadDetail();
    _loadFavoriteState();
  }

  Future<void> _loadDetail() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final Meal meal = await _api.fetchMealDetail(widget.meal.id);
      if (!mounted) return;
      setState(() {
        _fullMeal = meal;
        _isLoading = false;
      });
    } on MealApiException catch (e) {
      if (!mounted) return;
      setState(() {
        _errorMessage = e.message;
        _isLoading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _errorMessage = 'Something went wrong. Please try again.';
        _isLoading = false;
      });
    }
  }

    /// Checks if this meal is saved, to show a full or empty heart.
  Future<void> _loadFavoriteState() async {
    final bool saved = await _storage.isFavorite(widget.meal.id);
    if (!mounted) return;
    setState(() => _isFavorite = saved);
  }

  /// Called when the heart is tapped: add or remove the meal.
  Future<void> _toggleFavorite() async {
    final bool nowFavorite = await _storage.toggleFavorite(widget.meal);
    if (!mounted) return;
    setState(() => _isFavorite = nowFavorite);

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(nowFavorite
              ? 'Added to favorites'
              : 'Removed from favorites'),
          duration: const Duration(seconds: 1),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // We already know the name from the list, so show it right away.
            appBar: AppBar(
        title: Text(widget.meal.name),
        actions: [
          IconButton(
            tooltip: _isFavorite ? 'Remove from favorites' : 'Add to favorites',
            icon: Icon(
              _isFavorite ? Icons.favorite : Icons.favorite_border,
              color: _isFavorite ? Colors.amberAccent : null,
            ),
            onPressed: _toggleFavorite,
          ),
        ],
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_errorMessage != null) {
      return ErrorView(message: _errorMessage!, onRetry: _loadDetail);
    }

    final Meal meal = _fullMeal!; // safe: not loading and no error
    final TextTheme text = Theme.of(context).textTheme;

    return ListView(
      children: [
        // 1. Big image
        Image.network(
          meal.thumbnail,
          height: 260.0,
          width: double.infinity,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => const SizedBox(
            height: 260.0,
            child: Center(child: Icon(Icons.broken_image, size: 64.0)),
          ),
        ),

        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 2. Name
              Text(
                meal.name,
                style: text.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12.0),

              // 3. Category and area as chips
              Wrap(
                spacing: 8.0,
                runSpacing: 8.0,
                children: [
                  Chip(
                    avatar: const Icon(Icons.restaurant_menu, size: 18.0),
                    label: Text(meal.category),
                  ),
                  Chip(
                    avatar: const Icon(Icons.public, size: 18.0),
                    label: Text(meal.area),
                  ),
                ],
              ),
              const SizedBox(height: 24.0),

              // 4. Ingredients
              Text('Ingredients', style: text.titleLarge),
              const SizedBox(height: 8.0),
              // "..." spreads the list of widgets into this children list.
              ...meal.ingredients.map(
                (item) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.check_circle_outline, size: 18.0),
                      const SizedBox(width: 8.0),
                      Expanded(child: Text(item, style: text.bodyLarge)),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24.0),

              // 5. Instructions
              Text('Instructions', style: text.titleLarge),
              const SizedBox(height: 8.0),
              Text(
                meal.instructions,
                style: text.bodyLarge?.copyWith(height: 1.5), // line spacing
              ),
              const SizedBox(height: 24.0),
            ],
          ),
        ),
      ],
    );
  }
}