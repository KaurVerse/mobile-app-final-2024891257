import 'package:material_ui/material_ui.dart';
import 'package:recipe_explorer/models/category.dart';
import 'package:recipe_explorer/services/meal_api.dart';
import 'package:recipe_explorer/widgets/error_view.dart';
import 'package:recipe_explorer/screens/meal_list_screen.dart';
import 'package:recipe_explorer/screens/about_screen.dart';

import 'package:recipe_explorer/models/meal.dart';
import 'package:recipe_explorer/screens/meal_detail_screen.dart';

/// Home screen: shows all meal categories in a grid.
/// StatefulWidget because the data changes (loading -> categories or error).
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final MealApi _api = MealApi();

  List<Category> _categories = [];
  bool _isLoading = true;
  String? _errorMessage; // null = no error

    /// Bonus: load a random meal and open its detail screen.
  Future<void> _openRandomMeal() async {
    try {
      final Meal meal = await _api.fetchRandomMeal();
      if (!mounted) return;
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => MealDetailScreen(meal: meal)),
      );
    } on MealApiException catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(e.message)));
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Something went wrong. Please try again.')),
      );
    }
  }

  @override
  void initState() {
    super.initState();
    _loadCategories(); // initState cannot be async, so we call an async method ....... starts loading as soon as the screen appears.
  }

  Future<void> _loadCategories() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final List<Category> categories = await _api.fetchCategories();
      if (!mounted) return; // the screen may be gone after await
      setState(() {
        _categories = categories;
        _isLoading = false;
      });
    } on MealApiException catch (e) {
      if (!mounted) return;
      setState(() {
        _errorMessage = e.message; // our friendly message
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
            appBar: AppBar(
        title: const Text('Global Tadka'),
        actions: [
          IconButton(
            tooltip: 'About',
            icon: const Icon(Icons.info_outline),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AboutScreen()),
              );
            },
          ),
        ],
      ),
      body: _buildBody(),
            floatingActionButton: FloatingActionButton.extended(
        onPressed: _openRandomMeal,
        icon: const Icon(Icons.shuffle),
        label: const Text('Random meal'),
      ),
    );
  }

  /// Chooses what to show: loading, error, or the grid.
  Widget _buildBody() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_errorMessage != null) {
      return ErrorView(message: _errorMessage!, onRetry: _loadCategories);
    }
    return GridView.builder(
      // Extra space at the bottom so the last row is not hidden by the button.
      padding: const EdgeInsets.fromLTRB(12.0, 12.0, 12.0, 88.0),      itemCount: _categories.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, // 2 columns
        mainAxisSpacing: 12.0,
        crossAxisSpacing: 12.0,
      ),
      itemBuilder: (context, index) {
        final Category category = _categories[index];
        return _CategoryCard(
          category: category,
          // onTap: () {
          //   // Step 5 replaces this with navigation to the meal list.
          //   ScaffoldMessenger.of(context).showSnackBar(
          //     SnackBar(content: Text('You tapped ${category.name}')),
          //   );
          // },
                    onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    MealListScreen(categoryName: category.name),
              ),
            );
          },
        );
      },
    );
  }
}

/// One card in the grid: category image + name.
class _CategoryCard extends StatelessWidget {
  const _CategoryCard({required this.category, required this.onTap});

  final Category category;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias, // keeps the tap effect inside the rounded corners
      child: InkWell(
        onTap: onTap,
        child: Column(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Image.network(
                  category.thumbnail,
                  fit: BoxFit.contain,
                  // If one image fails, show an icon instead of a red error.
                  errorBuilder: (context, error, stackTrace) =>
                      const Icon(Icons.broken_image, size: 48.0),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 12.0),
              child: Text(
                category.name,
                style: const TextStyle(
                  fontSize: 16.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}