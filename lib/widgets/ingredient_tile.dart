import 'package:flutter/material.dart';

class IngredientTile extends StatelessWidget {
  final String text;
  const IngredientTile({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Text(text),
      ),
    );
  }
}


