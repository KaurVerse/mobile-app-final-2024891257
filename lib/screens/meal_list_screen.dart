import 'package:material_ui/material_ui.dart';
import 'package:recipe_explorer/models/meal.dart';
import 'package:recipe_explorer/services/meal_api.dart';
import 'package:recipe_explorer/widgets/error_view.dart';
import 'package:recipe_explorer/widgets/meal_card.dart';
import 'package:recipe_explorer/screens/meal_detail_screen.dart';

/// Shows the meals in one category, e.g. all "Seafood" meals.
class MealListScreen extends StatefulWidget {
  const MealListScreen({super.key, required this.categoryName});

  /// Passed in from the Home screen (like passing the BMI result).
  final String categoryName;

  @override
  State<MealListScreen> createState() => _MealListScreenState();
}

class _MealListScreenState extends State<MealListScreen> {
  final MealApi _api = MealApi();

  List<Meal> _meals = [];
  bool _isLoading = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _loadMeals();
  }

  Future<void> _loadMeals() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      // widget.categoryName = the value given to MealListScreen(...)
      final List<Meal> meals =
          await _api.fetchMealsByCategory(widget.categoryName);
      if (!mounted) return;
      setState(() {
        _meals = meals;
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.categoryName)),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_errorMessage != null) {
      return ErrorView(message: _errorMessage!, onRetry: _loadMeals);
    }
    if (_meals.isEmpty) {
      return const Center(child: Text('No meals in this category.'));
    }
    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      itemCount: _meals.length,
      itemBuilder: (context, index) {
        final Meal meal = _meals[index];
        return MealCard(
          meal: meal,
                   onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => MealDetailScreen(meal: meal),
              ),
            );
          },
        );
      },
    );
  }
}