import 'package:material_ui/material_ui.dart';

/// Search screen. Step 8 adds the text field and results.
class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Search')),
      body: const Center(child: Text('Search will appear here')),
    );
  }
}