import 'package:material_ui/material_ui.dart';
import 'package:recipe_explorer/models/meal.dart';
import 'package:recipe_explorer/screens/meal_detail_screen.dart';
import 'package:recipe_explorer/services/meal_api.dart';
import 'package:recipe_explorer/widgets/error_view.dart';
import 'package:recipe_explorer/widgets/meal_card.dart';

/// Search screen: type a meal name, see the matching meals.
class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final MealApi _api = MealApi();
  final TextEditingController _controller = TextEditingController();

  List<Meal> _results = [];
  bool _isLoading = false;     // false at first: nothing to load yet
  String? _errorMessage;
  bool _hasSearched = false;   // to tell "not searched yet" from "found nothing"
  String _lastQuery = '';

  @override
  void dispose() {
    _controller.dispose(); // controllers must be disposed to free memory
    super.dispose();
  }

  Future<void> _search() async {
    final String query = _controller.text.trim();
    if (query.isEmpty) return; // ignore empty searches

    FocusScope.of(context).unfocus(); // hide the keyboard

    setState(() {
      _isLoading = true;
      _errorMessage = null;
      _hasSearched = true;
      _lastQuery = query;
    });

    try {
      final List<Meal> results = await _api.searchMeals(query);
      if (!mounted) return;
      setState(() {
        _results = results;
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
      appBar: AppBar(title: const Text('Search')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              controller: _controller,
              textInputAction: TextInputAction.search, // "search" key on keyboard
              onSubmitted: (_) => _search(),
              decoration: InputDecoration(
                hintText: 'Search meals, e.g. chicken',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.arrow_forward),
                  onPressed: _search,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.0),
                ),
              ),
            ),
          ),
          // Expanded: the results take all the space left under the text field.
          Expanded(child: _buildResults()),
        ],
      ),
    );
  }

  Widget _buildResults() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_errorMessage != null) {
      return ErrorView(message: _errorMessage!, onRetry: _search);
    }
    if (!_hasSearched) {
      return const _InfoMessage(
        icon: Icons.restaurant,
        text: 'Type a meal name and press search.',
      );
    }
    if (_results.isEmpty) {
      return _InfoMessage(
        icon: Icons.search_off,
        text: 'No meals found for "$_lastQuery".\nTry another name.',
      );
    }
    return ListView.builder(
      itemCount: _results.length,
      itemBuilder: (context, index) {
        final Meal meal = _results[index];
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

/// A big icon with a short message under it, centered.
class _InfoMessage extends StatelessWidget {
  const _InfoMessage({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 72.0, color: Colors.grey),
            const SizedBox(height: 16.0),
            Text(
              text,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16.0),
            ),
          ],
        ),
      ),
    );
  }
}