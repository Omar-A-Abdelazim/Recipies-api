import 'package:flutter/material.dart';

class RecipeDescription extends StatelessWidget {
  final String summary;

  const RecipeDescription({super.key, required this.summary});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Text(summary, style: const TextStyle(fontSize: 18)),
    );
  }
}
