import 'package:material_ui/material_ui.dart';
/// Home screen. In Step 4 it will show the category grid.
/// For now it is a placeholder so the app runs.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Recipe Explorer'),
      ),
      body: const Center(
        child: Text('Categories will appear here'),
      ),
    );
  }
}