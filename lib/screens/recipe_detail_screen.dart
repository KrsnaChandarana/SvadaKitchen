import 'package:flutter/material.dart';

import '../models/recipe_model.dart';

class RecipeDetailScreen extends StatefulWidget {
  final Recipe recipe;
  const RecipeDetailScreen({super.key, required this.recipe});

  @override
  State<RecipeDetailScreen> createState() => _RecipeDetailScreenState();
}

class _RecipeDetailScreenState extends State<RecipeDetailScreen> {
  int persons = 1;

  String _scaleLine(String line, int factor) {
    // Very simple scaling: multiply first number found in the string by factor.
    final regex = RegExp(r"(\d+\.?\d*)");
    final match = regex.firstMatch(line);
    if (match == null) return line;
    final numStr = match.group(0)!;
    final value = double.tryParse(numStr) ?? 0;
    final scaled = (value * factor).toStringAsFixed(value % 1 == 0 ? 0 : 2);
    return line.replaceFirst(numStr, scaled);
  }

  @override
  Widget build(BuildContext context) {
    final r = widget.recipe;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(r.name)),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AspectRatio(
              aspectRatio: 16 / 9,
              child: r.imageUrl.isNotEmpty
                  ? Image.network(r.imageUrl, fit: BoxFit.cover)
                  : Container(color: Colors.orange.shade50, child: const Icon(Icons.image, size: 64)),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Chip(label: Text('⏰ ${r.time}')),
                      const SizedBox(width: 8),
                      Chip(label: Text('🔥 ${r.difficulty}')),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(r.description, style: theme.textTheme.bodyMedium),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('👥 Number of Persons'),
                      Row(
                        children: [
                          IconButton(onPressed: persons > 1 ? () => setState(() => persons--) : null, icon: const Icon(Icons.remove_circle_outline)),
                          Text('$persons'),
                          IconButton(onPressed: () => setState(() => persons++), icon: const Icon(Icons.add_circle_outline)),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text('Ingredients', style: theme.textTheme.titleLarge),
                  const SizedBox(height: 8),
                  ...r.ingredients.map((line) => Card(
                        margin: const EdgeInsets.symmetric(vertical: 4),
                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Text(_scaleLine(line, persons)),
                        ),
                      )),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => Navigator.pushNamed(context, '/steps', arguments: r),
                      child: const Text('Start Cooking'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}


