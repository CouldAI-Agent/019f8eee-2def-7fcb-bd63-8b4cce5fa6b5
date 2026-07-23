import 'package:flutter/material.dart';

class SimpleTextScreen extends StatelessWidget {
  final String title;
  const SimpleTextScreen({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.construction, size: 64, color: Colors.cyan.withOpacity(0.5)),
          const SizedBox(height: 16),
          Text(
            title,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(color: Colors.white),
          ),
          const SizedBox(height: 8),
          const Text('Coming soon...', style: TextStyle(color: Colors.white70)),
        ],
      ),
    );
  }
}
