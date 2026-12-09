import 'package:material_ui/material_ui.dart';

/// About screen: who made this app (like the Name Card project).
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final TextTheme text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const CircleAvatar(
                radius: 70.0,
                backgroundImage: AssetImage('assets/images/profile.jpeg'),
              ),
              const SizedBox(height: 20.0),
              Text(
                'Jaspreet Kaur',
                style: text.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4.0),
              Text('Student ID: 2024891257', style: text.titleMedium),
              const SizedBox(height: 24.0),
              const Divider(),
              const SizedBox(height: 16.0),
              Text('Recipe Explorer', style: text.titleLarge),
              const SizedBox(height: 8.0),
              const Text(
                'Mobile App Design (Flutter), Final Project 2026-2\n'
                'Recipe data from TheMealDB',
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}